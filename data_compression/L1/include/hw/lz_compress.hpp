/*
 * (c) Copyright 2019-2022 Xilinx, Inc. All rights reserved.
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *     http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 *
 */
#ifndef _XFCOMPRESSION_LZ_COMPRESS_HPP_
#define _XFCOMPRESSION_LZ_COMPRESS_HPP_

/**
 * @file lz_compress.hpp
 * @brief Header for modules used in LZ4 and snappy compression kernels.
 *
 * This file is part of Vitis Data Compression Library.
 */
#include "compress_utils.hpp"
#include "hls_stream.h"

#include <ap_int.h>
#include <assert.h>
#include <stdint.h>

namespace xf {
namespace compression {

/**
 * @brief This module reads input literals from stream and updates
 * match length and offset of each literal.
 *
 * @tparam MATCH_LEN match length
 * @tparam MIN_MATCH minimum match
 * @tparam LZ_MAX_OFFSET_LIMIT maximum offset limit
 * @tparam MATCH_LEVEL match level
 * @tparam MIN_OFFSET minimum offset
 * @tparam LZ_DICT_SIZE dictionary size
 *
 * @param inStream input stream
 * @param outStream output stream
 * @param input_size input size
 */
template <int MATCH_LEN,
          int MIN_MATCH,
          int LZ_MAX_OFFSET_LIMIT,
          int MATCH_LEVEL = 6,
          int MIN_OFFSET = 1,
          int LZ_DICT_SIZE = 1 << 12,
          int LEFT_BYTES = 64>
void lzCompress(hls::stream<ap_uint<8> >& inStream, hls::stream<ap_uint<32> >& outStream, uint32_t input_size) {
    const int c_dictEleWidth = (MATCH_LEN * 8 + 24);
    typedef ap_uint<MATCH_LEVEL * c_dictEleWidth> uintDictV_t;
    typedef ap_uint<c_dictEleWidth> uintDict_t;

    if (input_size == 0) return;
    
    // 优化：使用双端口BRAM提高字典访问带宽
    uintDictV_t dict[LZ_DICT_SIZE];
#pragma HLS BIND_STORAGE variable = dict type = RAM_T2P impl = BRAM
#pragma HLS ARRAY_PARTITION variable = dict cyclic factor = 2 dim = 1

    uintDictV_t resetValue = 0;
    for (int i = 0; i < MATCH_LEVEL; i++) {
#pragma HLS UNROLL
        resetValue.range((i + 1) * c_dictEleWidth - 1, i * c_dictEleWidth + MATCH_LEN * 8) = -1;
    }

// 优化：增加初始化并行度
dict_flush:
    for (int i = 0; i < LZ_DICT_SIZE; i += 32) {
#pragma HLS PIPELINE II = 1
#pragma HLS UNROLL FACTOR = 4
        dict[i] = resetValue;
    }

    // 优化：预读缓冲区提高数据准备效率
    uint8_t present_window[MATCH_LEN];
    uint8_t next_window[MATCH_LEN];
    uint8_t next_window[MATCH_LEN];
#pragma HLS ARRAY_PARTITION variable = present_window complete
#pragma HLS ARRAY_PARTITION variable = next_window complete
    
    for (uint8_t i = 1; i < MATCH_LEN; i++) {
#pragma HLS PIPELINE off
        present_window[i] = inStream.read();
    }
    
    // 预读下一个窗口数据
    for (uint8_t i = 0; i < MATCH_LEN - 1; i++) {
#pragma HLS PIPELINE off
        next_window[i] = present_window[i + 1];
    }
    if (MATCH_LEN < input_size - LEFT_BYTES) {
        next_window[MATCH_LEN - 1] = inStream.read();
    }

lz_compress:
    for (uint32_t i = MATCH_LEN - 1; i < input_size - LEFT_BYTES; i++) {
#pragma HLS PIPELINE II = 1
#pragma HLS dependence variable = dict inter false
        
        
        uint32_t currIdx = i - MATCH_LEN + 1;
        
        // 优化：使用预准备的窗口数据，减少移位操作
        for (int m = 0; m < MATCH_LEN; m++) {
#pragma HLS UNROLL
            present_window[m] = next_window[m];
        }
        
        // 准备下一个窗口
        if (i + 1 < input_size - LEFT_BYTES) {
            for (int m = 0; m < MATCH_LEN - 1; m++) {
#pragma HLS UNROLL
                next_window[m] = next_window[m + 1];
            }
            next_window[MATCH_LEN - 1] = inStream.read();
        }

        // 优化：改进哈希函数，更好的分布
        uint32_t hash = 0;
        if (MIN_MATCH == 3) {
            // 使用更均匀的哈希函数
            hash = ((present_window[0] << 6) ^ (present_window[1] << 4) ^ (present_window[2] << 2)) & (LZ_DICT_SIZE - 1);
        } else {
            hash = ((present_window[0] << 9) ^ (present_window[1] << 6) ^ 
                   (present_window[2] << 3) ^ present_window[3]) & (LZ_DICT_SIZE - 1);
        }

        // Dictionary Lookup and Update - 优化为单周期操作
        uintDictV_t dictReadValue = dict[hash];
        uintDictV_t dictReadValue_next = dict[hash_stage1[1]];
        
        // Dictionary update
        uintDictV_t dictWriteValue = dictReadValue << c_dictEleWidth;
        
        // 优化：并行准备写入数据
        ap_uint<MATCH_LEN * 8> windowData = 0;
        for (int m = 0; m < MATCH_LEN; m++) {
#pragma HLS UNROLL
            windowData.range((m + 1) * 8 - 1, m * 8) = present_window[m];
            dictWriteValue.range((m + 1) * 8 - 1, m * 8) = present_window[m];
        }
        dictWriteValue.range(c_dictEleWidth - 1, MATCH_LEN * 8) = currIdx;
        dict[hash] = dictWriteValue;

        // 优化：并行匹配搜索，减少关键路径
        uint8_t match_length = 0;
        uint32_t match_offset = 0;
        
        // 使用局部变量存储最佳匹配，避免依赖
        uint8_t best_len[MATCH_LEVEL];
        uint32_t best_offset[MATCH_LEVEL];
        bool valid_match[MATCH_LEVEL];
        
#pragma HLS ARRAY_PARTITION variable = best_len complete
#pragma HLS ARRAY_PARTITION variable = best_offset complete  
#pragma HLS ARRAY_PARTITION variable = valid_match complete

        for (int l = 0; l < MATCH_LEVEL; l++) {
#pragma HLS UNROLL
            uint8_t len = 0;
            bool done = 0;
            uintDict_t compareWith = dictReadValue.range((l + 1) * c_dictEleWidth - 1, l * c_dictEleWidth);
            uint32_t compareIdx = compareWith.range(c_dictEleWidth - 1, MATCH_LEN * 8);
            
            // 优化：并行比较所有字节
            ap_uint<MATCH_LEN * 8> compareData = compareWith.range(MATCH_LEN * 8 - 1, 0);
            ap_uint<MATCH_LEN> matchMask = 0;
            
            for (int m = 0; m < MATCH_LEN; m++) {
#pragma HLS UNROLL
                matchMask[m] = (windowData.range((m + 1) * 8 - 1, m * 8) == 
                               compareData.range((m + 1) * 8 - 1, m * 8));
            }
            
            // 快速计算匹配长度
            if (matchMask[0]) {
                len = 1;
                if (MATCH_LEN > 1 && matchMask[1]) {
                    len = 2;
                    if (MATCH_LEN > 2 && matchMask[2]) {
                        len = 3;
                        if (MATCH_LEN > 3 && matchMask[3]) {
                            len = 4;
                        }
                    }
                }
            }
            
            bool offset_valid = (currIdx > compareIdx) && 
                               ((currIdx - compareIdx) < LZ_MAX_OFFSET_LIMIT) &&
                               ((currIdx - compareIdx - 1) >= MIN_OFFSET);
            
            bool length_valid = (len >= MIN_MATCH);
            
            // LZ4特殊规则：3字节匹配距离限制
            if ((len == 3) && ((currIdx - compareIdx - 1) > 4096)) {
                length_valid = false;
            }
            
            valid_match[l] = length_valid && offset_valid;
            best_len[l] = valid_match[l] ? len : 0;
            best_offset[l] = valid_match[l] ? (currIdx - compareIdx - 1) : 0;
        }
        
        // 优化：并行选择最佳匹配
        for (int l = 0; l < MATCH_LEVEL; l++) {
#pragma HLS UNROLL
            if (best_len[l] > match_length) {
                match_length = best_len[l];
                match_offset = best_offset[l];
            }
        }
        
        ap_uint<32> outValue = 0;
        outValue.range(7, 0) = present_window[0];
        outValue.range(15, 8) = best_len;
        outValue.range(31, 16) = best_offset;
        outStream << outValue;
    }
    
    
lz_compress_leftover:
    for (int m = 1; m < MATCH_LEN; m++) {
#pragma HLS PIPELINE II = 1
        ap_uint<32> outValue = 0;
        outValue.range(7, 0) = present_window[m];
        outStream << outValue;
    }
    
    
lz_left_bytes:
    for (int l = 0; l < LEFT_BYTES; l++) {
#pragma HLS PIPELINE II = 1
        ap_uint<32> outValue = 0;
        outValue.range(7, 0) = (l < 4) ? prefetch_buf[l] : (uint8_t)inStream.read();
        outStream << outValue;
    }
}


/**
 * @brief This is stream-in-stream-out module used for lz compression. It reads input literals from stream and updates
 * match length and offset of each literal.
 *
 * @tparam MAX_INPUT_SIZE maximum input size
 * @tparam SIZE_DT size data type
 * @tparam MATCH_LEN match length
 * @tparam MIN_MATCH minimum match
 * @tparam LZ_MAX_OFFSET_LIMIT maximum offset limit
 * @tparam CORE_ID core ID
 * @tparam MATCH_LEVEL match level
 * @tparam MIN_OFFSET minimum offset
 * @tparam LZ_DICT_SIZE dictionary size
 * @tparam LEFT_BYTES left bytes
 *
 * @param inStream input stream
 * @param outStream output stream
 */
template <int MAX_INPUT_SIZE = 64 * 1024,
          class SIZE_DT = uint32_t,
          int MATCH_LEN,
          int MIN_MATCH,
          int LZ_MAX_OFFSET_LIMIT,
          int CORE_ID = 0,
          int MATCH_LEVEL = 6,
          int MIN_OFFSET = 1,
          int LZ_DICT_SIZE = 1 << 12,
          int LEFT_BYTES = 64>
void lzCompress(hls::stream<IntVectorStream_dt<8, 1> >& inStream, hls::stream<IntVectorStream_dt<32, 1> >& outStream) {
#pragma HLS INLINE off
    
    const uint16_t c_indxBitCnts = 24;
    const uint16_t c_fifo_depth = LEFT_BYTES + 2;
    const int c_dictEleWidth = (MATCH_LEN * 8 + c_indxBitCnts);
    typedef ap_uint<MATCH_LEVEL * c_dictEleWidth> uintDictV_t;
    typedef ap_uint<c_dictEleWidth> uintDict_t;
    const uint32_t totalDictSize = (1 << (c_indxBitCnts - 1));
    
    const uint32_t totalDictSize = (1 << (c_indxBitCnts - 1));
    
#ifndef AVOID_STATIC_MODE
    static bool resetDictFlag = true;
    static uint32_t relativeNumBlocks = 0;
#else
    bool resetDictFlag = true;
    uint32_t relativeNumBlocks = 0;
#endif

    // 优化：使用URAM提高字典容量和带宽
    uintDictV_t dict[LZ_DICT_SIZE];
#pragma HLS RESOURCE variable = dict core = XPM_MEMORY uram
#pragma HLS ARRAY_PARTITION variable = dict cyclic factor = 2 dim = 1

    // 优化：增加本地缓冲区大小，提高数据预取效率
    uint8_t present_window[MATCH_LEN];
    uint8_t lookahead_buffer[MATCH_LEN * 2];
#pragma HLS ARRAY_PARTITION variable = present_window complete
#pragma HLS ARRAY_PARTITION variable = lookahead_buffer complete
    
    hls::stream<uint8_t> lclBufStream("lclBufStream");
#pragma HLS STREAM variable = lclBufStream depth = c_fifo_depth
#pragma HLS BIND_STORAGE variable = lclBufStream type = fifo impl = srl

    IntVectorStream_dt<8, 1> inVal;
    IntVectorStream_dt<32, 1> outValue;
    
    
    while (true) {
        uint32_t iIdx = 0;
        
        
        if (resetDictFlag) {
            ap_uint<MATCH_LEVEL* c_dictEleWidth> resetValue = 0;
            for (int i = 0; i < MATCH_LEVEL; i++) {
#pragma HLS UNROLL
                resetValue.range((i + 1) * c_dictEleWidth - 1, i * c_dictEleWidth + MATCH_LEN * 8) = -1;
            }
        // 优化：提高字典初始化并行度
        dict_flush:
            for (int i = 0; i < LZ_DICT_SIZE; i++) {
#pragma HLS PIPELINE II = 1
#pragma HLS UNROLL FACTOR = 4
                dict[i] = resetValue;
            }
            resetDictFlag = false;
            relativeNumBlocks = 0;
        } else {
            relativeNumBlocks++;
        }
        
        
        auto nextVal = inStream.read();
        if (nextVal.strobe == 0) {
            outValue.strobe = 0;
            outStream << outValue;
            break;
        }
    
    // 优化：批量填充前瞻缓冲区
    lz_fill_present_win:
        while (iIdx < MATCH_LEN - 1) {
#pragma HLS PIPELINE II = 1
            inVal = nextVal;
            nextVal = inStream.read();
            present_window[++iIdx] = inVal.data[0];
            if (iIdx < MATCH_LEN * 2 - 1) {
                lookahead_buffer[iIdx] = inVal.data[0];
            }
        }
    
    lz_fill_circular_buf:
        for (uint16_t i = 0; i < LEFT_BYTES + 2; ++i) {
#pragma HLS PIPELINE II = 1
            inVal = nextVal;
            nextVal = inStream.read();
            lclBufStream << inVal.data[0];
        }
        
        
        outValue.strobe = 1;

    lz_compress:
        for (; nextVal.strobe != 0; ++iIdx) {
#pragma HLS PIPELINE II = 1
            
            uint32_t currIdx = (iIdx + (relativeNumBlocks * MAX_INPUT_SIZE)) - MATCH_LEN + 1;
            
            auto inValue = lclBufStream.read();
            lclBufStream << nextVal.data[0];
            nextVal = inStream.read();

            // 优化：减少窗口移位操作
            for (uint8_t m = 0; m < MATCH_LEN - 1; m++) {
#pragma HLS UNROLL
                present_window[m] = present_window[m + 1];
            }
            present_window[MATCH_LEN - 1] = inValue;

            // 优化：改进哈希函数分布
            uint32_t hash = 0;
            if (MIN_MATCH == 3) {
                hash = ((present_window[0] << 6) ^ (present_window[1] << 4) ^ 
                       (present_window[2] << 2)) & (LZ_DICT_SIZE - 1);
            } else {
                hash = ((present_window[0] << 9) ^ (present_window[1] << 6) ^ 
                       (present_window[2] << 3) ^ present_window[3]) & (LZ_DICT_SIZE - 1);
            }

            // Dictionary operations
            uintDictV_t dictReadValue = dict[hash];
            
            uintDictV_t dictWriteValue = dictReadValue << c_dictEleWidth;
            for (int m = 0; m < MATCH_LEN; m++) {
#pragma HLS UNROLL
                dictWriteValue.range((m + 1) * 8 - 1, m * 8) = present_window[m];
            }
            dictWriteValue.range(c_dictEleWidth - 1, MATCH_LEN * 8) = currIdx;
            dict[hash] = dictWriteValue;

            // 优化：并行匹配搜索
            uint8_t match_length = 0;
            uint32_t match_offset = 0;
            
            uint8_t candidate_len[MATCH_LEVEL];
            uint32_t candidate_offset[MATCH_LEVEL];
            bool candidate_valid[MATCH_LEVEL];
            
#pragma HLS ARRAY_PARTITION variable = candidate_len complete
#pragma HLS ARRAY_PARTITION variable = candidate_offset complete
#pragma HLS ARRAY_PARTITION variable = candidate_valid complete

            for (int l = 0; l < MATCH_LEVEL; l++) {
#pragma HLS UNROLL
                uint8_t len = 0;
                uintDict_t compareWith = dictReadValue.range((l + 1) * c_dictEleWidth - 1, l * c_dictEleWidth);
                uint32_t compareIdx = compareWith.range(c_dictEleWidth - 1, MATCH_LEN * 8);
                
                // 优化：使用位运算加速字节比较
                ap_uint<MATCH_LEN * 8> windowData = 0;
                ap_uint<MATCH_LEN * 8> compareData = compareWith.range(MATCH_LEN * 8 - 1, 0);
                
                for (uint8_t m = 0; m < MATCH_LEN; m++) {
#pragma HLS UNROLL
                    windowData.range((m + 1) * 8 - 1, m * 8) = present_window[m];
                }
                
                // 快速匹配长度计算
                ap_uint<MATCH_LEN> matches = 0;
                for (uint8_t m = 0; m < MATCH_LEN; m++) {
#pragma HLS UNROLL
                    matches[m] = (windowData.range((m + 1) * 8 - 1, m * 8) == 
                                 compareData.range((m + 1) * 8 - 1, m * 8));
                }
                
                if (matches[0]) {
                    len = 1;
                    if (MATCH_LEN > 1 && matches[1]) {
                        len = 2;
                        if (MATCH_LEN > 2 && matches[2]) {
                            len = 3;
                            if (MATCH_LEN > 3 && matches[3]) {
                                len = 4;
                            }
                        }
                    }
                }
                
                bool valid = (len >= MIN_MATCH) && (currIdx > compareIdx) && 
                            ((currIdx - compareIdx) < LZ_MAX_OFFSET_LIMIT) &&
                            ((currIdx - compareIdx - 1) >= MIN_OFFSET) &&
                            (compareIdx >= (relativeNumBlocks * MAX_INPUT_SIZE));
                
                if ((len == 3) && ((currIdx - compareIdx - 1) > 4096)) {
                    valid = false;
                }
                
                candidate_valid[l] = valid;
                candidate_len[l] = valid ? len : 0;
                candidate_offset[l] = valid ? (currIdx - compareIdx - 1) : 0;
            }
            
            // 并行选择最优匹配
            for (int l = 0; l < MATCH_LEVEL; l++) {
#pragma HLS UNROLL
                if (candidate_len[l] > match_length) {
                    match_length = candidate_len[l];
                    match_offset = candidate_offset[l];
                }
            }
            
            
            outValue.data[0].range(7, 0) = present_window[0];
            outValue.data[0].range(15, 8) = best_len;
            outValue.data[0].range(31, 16) = best_offset;
            outStream << outValue;
        }

        outValue.data[0] = 0;
        
        
    lz_compress_leftover:
        for (uint8_t m = 1; m < MATCH_LEN; ++m) {
#pragma HLS PIPELINE II = 1
            outValue.data[0].range(7, 0) = present_window[m];
            outStream << outValue;
        }
        
        
    lz_left_bytes:
        for (uint16_t l = 0; l < LEFT_BYTES; ++l) {
#pragma HLS PIPELINE II = 1
            outValue.data[0].range(7, 0) = lclBufStream.read();
            outStream << outValue;
        }

        resetDictFlag = ((relativeNumBlocks * MAX_INPUT_SIZE) >= (totalDictSize)) ? true : false;
        outValue.strobe = 0;
        outStream << outValue;
    }
}

} // namespace compression
} // namespace xf
#endif // _XFCOMPRESSION_LZ_COMPRESS_HPP_
