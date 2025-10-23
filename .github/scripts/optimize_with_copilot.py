#!/usr/bin/env python3
"""
使用GitHub Copilot优化HLS代码的自动化脚本

用法:
    python optimize_with_copilot.py --problem sha256 --stage pipeline
    python optimize_with_copilot.py --problem lz4 --stage pragma --file L1/include/hw/lz4_compress.hpp
    python optimize_with_copilot.py --problem cholesky --stage analysis --report hls/hls/syn/report/csynth.rpt
"""

import argparse
import os
import sys
import re
from pathlib import Path
from typing import Optional, Dict, List

# 添加prompts目录到路径
PROMPTS_DIR = Path(__file__).parent.parent / "prompts"
sys.path.insert(0, str(PROMPTS_DIR))


# 动态加载HLSPromptBuilder，避免静态分析器的导入错误并兼容缺失路径
def _load_prompt_builder():
    import importlib.util

    module_name = "hls_optimization_prompts"
    module_path = PROMPTS_DIR / f"{module_name}.py"
    if module_path.exists():
        spec = importlib.util.spec_from_file_location(module_name, str(module_path))
        if spec and spec.loader:
            module = importlib.util.module_from_spec(spec)
            spec.loader.exec_module(module)  # type: ignore[attr-defined]
            return getattr(module, "HLSPromptBuilder", None)
    return None


class HLSOptimizer:
    """HLS代码优化助手"""

    PROBLEM_CONFIG = {
        "sha256": {
            "name": "SHA-256",
            "description": "cryptographic hash function",
            "test_path": "security/L1/tests/hmac/sha256",
            "header_path": "security/L1/include/xf_security/sha224_256.hpp",
            "key_functions": ["sha256Digest", "generateMsgSchedule", "preProcessing"],
        },
        "lz4": {
            "name": "LZ4 Compress",
            "description": "lossless data compression",
            "test_path": "data_compression/L1/tests/lz4_compress",
            "header_path": "data_compression/L1/include/hw/lz4_compress.hpp",
            "key_functions": ["lz4Core", "lz4Compress"],
        },
        "cholesky": {
            "name": "Cholesky",
            "description": "matrix decomposition with complex fixed-point",
            "test_path": "solver/L1/tests/cholesky/complex_fixed_arch0",
            "header_path": "solver/L1/include/hw/cholesky/cholesky_complex_fixed.hpp",
            "key_functions": ["cholesky_kernel", "cholesky"],
        },
    }

    def __init__(self, problem: str, workspace_root: Optional[str] = None):
        """
        初始化优化器

        Args:
            problem: 问题名称 (sha256/lz4/cholesky)
            workspace_root: 工作区根目录 (默认为当前目录向上查找)
        """
        if problem not in self.PROBLEM_CONFIG:
            raise ValueError(
                f"Unknown problem: {problem}. Choose from {list(self.PROBLEM_CONFIG.keys())}"
            )

        self.problem = problem
        self.config = self.PROBLEM_CONFIG[problem]

        # 查找工作区根目录
        if workspace_root:
            self.root = Path(workspace_root)
        else:
            found = self._find_workspace_root()
            if found is None:
                print(
                    "Error: Cannot determine workspace root (no .github directory found)"
                )
                sys.exit(1)
            self.root = found

        # 初始化提示词构建器
        PromptBuilderCls = _load_prompt_builder()
        if PromptBuilderCls is None:
            print("Error: Cannot import hls_optimization_prompts.py")
            print(
                f"Make sure the file exists in {PROMPTS_DIR}/ and defines HLSPromptBuilder"
            )
            sys.exit(1)

        self.builder = PromptBuilderCls(
            algo_name=self.config["name"],
            func_description=self.config["description"],
            problem_type=self.config["name"],
        )

        print(f"✓ Initialized optimizer for {self.config['name']}")
        print(f"✓ Workspace root: {self.root}")

    def _find_workspace_root(self) -> Optional[Path]:
        """向上查找包含.github目录的工作区根目录"""
        current = Path.cwd()
        while current != current.parent:
            if (current / ".github").exists():
                return current
            current = current.parent
        return None

    def get_test_path(self) -> Path:
        """获取测试目录的绝对路径"""
        return self.root / self.config["test_path"]

    def get_header_path(self) -> Path:
        """获取头文件的绝对路径"""
        return self.root / self.config["header_path"]

    def read_file(self, file_path: Path) -> str:
        """读取文件内容"""
        if not file_path.exists():
            raise FileNotFoundError(f"File not found: {file_path}")

        with open(file_path, "r", encoding="utf-8") as f:
            return f.read()

    def extract_function(self, code: str, function_name: str) -> Optional[str]:
        """
        从代码中提取指定函数

        Args:
            code: 完整代码
            function_name: 函数名

        Returns:
            函数代码 (包括注释和pragma)，如果未找到则返回None
        """
        # 简单的函数提取 (可能需要改进以处理嵌套)
        pattern = rf"((?:inline\s+|static\s+)*(?:void|int|[\w:]+)\s+{re.escape(function_name)}\s*\([^{{]*\{{(?:[^{{}}]*|\{{[^{{}}]*\}})*\}})"
        match = re.search(pattern, code, re.DOTALL)

        if match:
            return match.group(1)

        return None

    def generate_pipeline_prompt(self, target_file: Optional[Path] = None) -> str:
        """
        生成任务流水线化提示词

        Args:
            target_file: 目标文件路径 (如果为None则使用默认header)
        """
        if target_file is None:
            target_file = self.get_header_path()

        code = self.read_file(target_file)
        prompt = self.builder.build_task_pipeline_prompt(code)

        return prompt

    def generate_pragma_prompt(
        self,
        target_file: Optional[Path] = None,
        function_name: Optional[str] = None,
        pragmas: Optional[List[str]] = None,
    ) -> str:
        """
        生成Pragma优化提示词

        Args:
            target_file: 目标文件路径
            function_name: 指定函数名 (如果为None则使用整个文件)
            pragmas: 目标Pragma列表
        """
        if target_file is None:
            target_file = self.get_header_path()

        code = self.read_file(target_file)

        # 如果指定了函数名，提取该函数
        if function_name:
            extracted = self.extract_function(code, function_name)
            if extracted:
                code = extracted
            else:
                print(f"Warning: Function {function_name} not found, using entire file")

        prompt = self.builder.build_pragma_optimization_prompt(code, pragmas)

        return prompt

    def analyze_synthesis_report(self, report_file: Optional[Path] = None) -> str:
        """
        分析综合报告

        Args:
            report_file: 报告文件路径 (如果为None则自动查找)
        """
        if report_file is None:
            # 尝试查找默认报告位置
            test_path = self.get_test_path()
            possible_paths = [
                test_path / "hls" / "hls" / "syn" / "report" / "csynth.rpt",
                test_path / "hls" / "reports" / "hls_compile.rpt",
            ]

            print(possible_paths)
            for path in possible_paths:
                if path.exists():
                    report_file = path
                    break

            if report_file is None:
                raise FileNotFoundError(
                    "Cannot find synthesis report. Please specify --report path"
                )

        report_content = self.read_file(report_file)
        prompt = self.builder.build_analysis_prompt(report_content)

        return prompt

    def save_prompt(self, prompt: str, output_file: Path):
        """保存生成的提示词到文件"""
        output_file.parent.mkdir(parents=True, exist_ok=True)

        with open(output_file, "w", encoding="utf-8") as f:
            f.write(prompt)

        print(f"✓ Prompt saved to: {output_file}")

    def interactive_mode(self):
        """交互式优化模式"""
        print(f"\n{'='*60}")
        print(f"HLS Optimization Assistant - {self.config['name']}")
        print(f"{'='*60}\n")

        while True:
            print("\nWhat would you like to do?")
            print("1. Generate task pipeline prompt")
            print("2. Generate pragma optimization prompt")
            print("3. Analyze synthesis report")
            print("4. Get pragma reference")
            print("5. Exit")

            choice = input("\nEnter choice (1-5): ").strip()

            if choice == "1":
                self._interactive_pipeline()
            elif choice == "2":
                self._interactive_pragma()
            elif choice == "3":
                self._interactive_analysis()
            elif choice == "4":
                self._interactive_pragma_ref()
            elif choice == "5":
                print("Goodbye!")
                break
            else:
                print("Invalid choice. Please try again.")

    def _interactive_pipeline(self):
        """交互式生成流水线化提示"""
        print("\n--- Task Pipeline Optimization ---")

        use_default = (
            input(f"Use default file ({self.config['header_path']})? [Y/n]: ")
            .strip()
            .lower()
        )

        if use_default in ["", "y", "yes"]:
            target_file = None
        else:
            file_path = input("Enter file path (relative to workspace root): ").strip()
            target_file = self.root / file_path

        try:
            prompt = self.generate_pipeline_prompt(target_file)

            # 询问是否保存
            save = input("\nSave prompt to file? [Y/n]: ").strip().lower()
            if save in ["", "y", "yes"]:
                output_path = (
                    self.root
                    / ".github"
                    / "prompts"
                    / f"{self.problem}_pipeline.prompt.md"
                )
                self.save_prompt(prompt, output_path)

            # 显示提示词预览
            print("\n--- Prompt Preview (first 500 chars) ---")
            print(prompt[:500] + "...\n")

        except Exception as e:
            print(f"Error: {e}")

    def _interactive_pragma(self):
        """交互式生成Pragma优化提示"""
        print("\n--- Pragma Optimization ---")

        # 选择文件
        use_default = (
            input(f"Use default file ({self.config['header_path']})? [Y/n]: ")
            .strip()
            .lower()
        )

        if use_default in ["", "y", "yes"]:
            target_file = None
        else:
            file_path = input("Enter file path (relative to workspace root): ").strip()
            target_file = self.root / file_path

        # 选择函数
        print(f"\nKey functions: {', '.join(self.config['key_functions'])}")
        func_name = input(
            "Enter function name (or press Enter for entire file): "
        ).strip()
        if not func_name:
            func_name = None

        # 选择Pragma
        print(f"\nAvailable pragmas: {', '.join(self.builder.PRAGMA_KNOWLEDGE.keys())}")
        pragma_input = input(
            "Enter pragmas (comma-separated, or press Enter for auto-select): "
        ).strip()

        if pragma_input:
            pragmas = [p.strip() for p in pragma_input.split(",")]
        else:
            pragmas = None

        try:
            prompt = self.generate_pragma_prompt(target_file, func_name, pragmas)

            # 询问是否保存
            save = input("\nSave prompt to file? [Y/n]: ").strip().lower()
            if save in ["", "y", "yes"]:
                func_suffix = f"_{func_name}" if func_name else ""
                output_path = (
                    self.root
                    / ".github"
                    / "prompts"
                    / f"{self.problem}_pragma{func_suffix}.prompt.md"
                )
                self.save_prompt(prompt, output_path)

            # 显示提示词预览
            print("\n--- Prompt Preview (first 500 chars) ---")
            print(prompt[:500] + "...\n")

        except Exception as e:
            print(f"Error: {e}")

    def _interactive_analysis(self):
        """交互式分析综合报告"""
        print("\n--- Synthesis Report Analysis ---")

        use_default = input("Use default report location? [Y/n]: ").strip().lower()

        if use_default in ["", "y", "yes"]:
            report_file = None
        else:
            file_path = input(
                "Enter report file path (relative to workspace root): "
            ).strip()
            report_file = self.root / file_path

        try:
            prompt = self.analyze_synthesis_report(report_file)

            # 询问是否保存
            save = input("\nSave analysis prompt to file? [Y/n]: ").strip().lower()
            if save in ["", "y", "yes"]:
                output_path = (
                    self.root
                    / ".github"
                    / "prompts"
                    / f"{self.problem}_analysis.prompt.md"
                )
                self.save_prompt(prompt, output_path)

            # 显示提示词预览
            print("\n--- Prompt Preview (first 500 chars) ---")
            print(prompt[:500] + "...\n")

        except Exception as e:
            print(f"Error: {e}")

    def _interactive_pragma_ref(self):
        """交互式查看Pragma参考"""
        print("\n--- Pragma Reference ---")
        print(f"Available pragmas: {', '.join(self.builder.PRAGMA_KNOWLEDGE.keys())}")

        pragma_name = input("Enter pragma name: ").strip().upper()

        ref = self.builder.get_pragma_reference(pragma_name)
        print("\n" + ref)


def main():
    parser = argparse.ArgumentParser(
        description="HLS Code Optimization with GitHub Copilot"
    )

    parser.add_argument(
        "--problem",
        "-p",
        required=True,
        choices=["sha256", "lz4", "cholesky"],
        help="Problem to optimize",
    )

    parser.add_argument(
        "--stage",
        "-s",
        choices=["pipeline", "pragma", "analysis", "interactive"],
        default="interactive",
        help="Optimization stage",
    )

    parser.add_argument(
        "--file", "-f", type=str, help="Target file path (relative to workspace root)"
    )

    parser.add_argument(
        "--function", type=str, help="Target function name (for pragma optimization)"
    )

    parser.add_argument(
        "--pragmas", type=str, help="Comma-separated list of pragmas to apply"
    )

    parser.add_argument(
        "--report", type=str, help="Synthesis report file path (for analysis stage)"
    )

    parser.add_argument(
        "--output", "-o", type=str, help="Output file path for generated prompt"
    )

    parser.add_argument("--workspace", type=str, help="Workspace root directory")

    args = parser.parse_args()

    try:
        # 初始化优化器
        optimizer = HLSOptimizer(args.problem, args.workspace)

        # 根据stage执行对应操作
        if args.stage == "interactive":
            optimizer.interactive_mode()

        elif args.stage == "pipeline":
            target_file = Path(args.file) if args.file else None
            prompt = optimizer.generate_pipeline_prompt(target_file)

            if args.output:
                optimizer.save_prompt(prompt, Path(args.output))
            else:
                print(prompt)

        elif args.stage == "pragma":
            target_file = Path(args.file) if args.file else None
            pragmas = args.pragmas.split(",") if args.pragmas else None

            prompt = optimizer.generate_pragma_prompt(
                target_file, args.function, pragmas
            )

            if args.output:
                optimizer.save_prompt(prompt, Path(args.output))
            else:
                print(prompt)

        elif args.stage == "analysis":
            report_file = Path(args.report) if args.report else None
            prompt = optimizer.analyze_synthesis_report(report_file)

            if args.output:
                optimizer.save_prompt(prompt, Path(args.output))
            else:
                print(prompt)

    except Exception as e:
        print(f"Error: {e}", file=sys.stderr)
        sys.exit(1)


if __name__ == "__main__":
    main()
