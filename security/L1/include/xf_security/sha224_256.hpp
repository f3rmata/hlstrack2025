/*
 * Copyright 2019 Xilinx, Inc.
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
 */

#ifndef _XF_SECURITY_SHA224_256_HPP_
#define _XF_SECURITY_SHA224_256_HPP_

#include <ap_int.h>
#include <hls_stream.h>

#include "xf_security/utils.hpp"

// For debug
#ifndef __SYNTHESIS__
#include <cstdio>
#endif
#ifndef _DEBUG
#define _DEBUG (0)
#endif
#define _XF_SECURITY_VOID_CAST static_cast<void>
// XXX toggle here to debug this file
#define _XF_SECURITY_PRINT(msg...) \
    do {                           \
        if (_DEBUG) printf(msg);   \
    } while (0)

#define ROTR(n, x) ((x >> n) | (x << (32 - n)))
#define ROTL(n, x) ((x << n) | (x >> (32 - n)))
#define SHR(n, x) (x >> n)
#define CH(x, y, z) ((z) ^ ((x) & ((y) ^ (z))))
#define MAJ(x, y, z) (((x) & (y)) | ((z) & ((x) ^ (y))))
#define BSIG0(x) (ROTR(2, x) ^ ROTR(13, x) ^ ROTR(22, x))
#define BSIG1(x) (ROTR(6, x) ^ ROTR(11, x) ^ ROTR(25, x))
#define SSIG0(x) (ROTR(7, x) ^ ROTR(18, x) ^ SHR(3, x))
#define SSIG1(x) (ROTR(17, x) ^ ROTR(19, x) ^ SHR(10, x))

namespace xf {
namespace security {
namespace internal {
/// Processing block
struct SHA256Block {
    uint32_t M[16];
};

/// W pair for dual computation
struct WPair {
    uint32_t w0;
    uint32_t w1;
};

/// @brief Static config for SHA224 and SHA256.
template <bool do_sha224>
struct sha256_digest_config;

template <>
struct sha256_digest_config<true> {
    static const short numH = 7;
};

template <>
struct sha256_digest_config<false> {
    static const short numH = 8;
};

/// @brief Generate 512bit processing blocks for SHA224/SHA256 (pipeline)
/// with const width.
/// The performance goal of this function is to yield a 512b block per cycle.
/// @param msg_strm the message being hashed.
/// @param len_strm the message length in byte.
/// @param end_len_strm that flag to signal end of input.
/// @param blk_strm the 512-bit hash block.
/// @param nblk_strm the number of hash block for this message.
/// @param end_nblk_strm end flag for number of hash block.
inline void preProcessing(hls::stream<ap_uint<32> >& msg_strm,
                          hls::stream<ap_uint<64> >& len_strm,
                          hls::stream<bool>& end_len_strm,
                          hls::stream<SHA256Block>& blk_strm,
                          hls::stream<uint64_t>& nblk_strm,
                          hls::stream<bool>& end_nblk_strm) {
LOOP_SHA256_GENENERATE_MAIN:
    for (bool end_flag = end_len_strm.read(); !end_flag; end_flag = end_len_strm.read()) {
        // 架构优化：立即读取长度，先发送控制信号，延迟L的计算
        /// message length in byte.
        uint64_t len = len_strm.read();

        // 优化：立即计算blk_num并发送控制信号，让sha256Digest_merged立即启动
        // blk_num的计算只需要len，不需要L，所以可以提前发送
        uint64_t blk_num = (len >> 6) + 1 + ((len & 0x3f) > 55);
        nblk_strm.write(blk_num);
        end_nblk_strm.write(false);

        // 优化：L的计算延迟到真正需要时（只在最后append L时使用）
        // message length in bit（延迟计算，减少关键路径）
        uint64_t L = 8 * len;

    LOOP_SHA256_GEN_FULL_BLKS:
        for (uint64_t j = 0; j < uint64_t(len >> 6); ++j) {
#pragma HLS loop_tripcount min = 0 max = 1
#pragma HLS pipeline II = 1 // 优化：设置II=1，每个周期处理一个block
            /// message block.
            SHA256Block b0;
#pragma HLS array_partition variable = b0.M complete // Provide parallel access to all 16 message words.
        // this block will hold 64 byte of message.
        // 优化：完全展开循环，并行读取所有16个字，减少循环启动延迟
        LOOP_SHA256_GEN_ONE_FULL_BLK:
            for (int i = 0; i < 16; ++i) {
#pragma HLS unroll
                // 优化：并行读取，不等待序列化读取
                uint32_t l = msg_strm.read();

                // 优化：将 endian-swap 拆分成多个较浅的组合逻辑，降低单周期路径深度
                uint32_t l_s1 = ((0x000000ffUL & l) << 24);
                uint32_t l_s2 = ((0x0000ff00UL & l) << 8);
                uint32_t l_s3 = ((0x00ff0000UL & l) >> 8);
                uint32_t l_s4 = ((0xff000000UL & l) >> 24);

                l = l_s1 | l_s2 | l_s3 | l_s4;

                b0.M[i] = l;
                _XF_SECURITY_PRINT("DEBUG: M[%d] =\t%08x (32bx16)\n", i, b0.M[i]);
            }
            // 优化：立即发送block，让下游W_SCHEDULE更早启动
            blk_strm.write(b0);
            _XF_SECURITY_PRINT("DEBUG: block sent\n");
            // shift the buffer. high will be zero.
        }

        /// number of bytes not in blocks yet.
        char left = (char)(len & 0x3fULL); // < 64

        _XF_SECURITY_PRINT("DEBUG: sent = %d, left = %d\n", int(len & (-1ULL ^ 0x3fULL)), (int)left);

        if (left == 0) {
            // end at block boundary, start with pad 1.

            /// last block
            SHA256Block b;
#pragma HLS array_partition variable = b.M complete // Enable simultaneous word updates during padding.
            // pad 1
            b.M[0] = 0x80000000UL;
            _XF_SECURITY_PRINT("DEBUG: M[0] =\t%08x (pad 1)\n", b.M[0]);
        // zero
        LOOP_SHA256_GEN_PAD_13_ZEROS:
            for (int i = 1; i < 14; ++i) {
#pragma HLS unroll
                b.M[i] = 0;
                _XF_SECURITY_PRINT("DEBUG: M[%d] =\t%08x (zero)\n", i, b.M[i]);
            }
            // append L
            b.M[14] = (uint32_t)(0xffffffffUL & (L >> 32));
            b.M[15] = (uint32_t)(0xffffffffUL & (L));
            _XF_SECURITY_PRINT("DEBUG: M[%d] =\t%08x (append L)\n", 14, b.M[14]);
            _XF_SECURITY_PRINT("DEBUG: M[%d] =\t%08x (append L)\n", 15, b.M[15]);
            // emit
            blk_strm.write(b);
        } else if (left < 56) {
            // can pad 1 and append L.

            // last message block.
            SHA256Block b;
#pragma HLS array_partition variable = b.M complete

        LOOP_SHA256_GEN_COPY_TAIL_AND_ONE:
            for (int i = 0; i < 14; ++i) {
#pragma HLS pipeline II = 1
#pragma HLS loop_tripcount min = 14 max = 14
                if (i < (left >> 2)) {
                    uint32_t l = msg_strm.read();
                    // pad 1 byte not in this word
                    // XXX algorithm assumes big-endian.
                    uint32_t l_s1 = ((0x000000ffUL & l) << 24);
                    uint32_t l_s2 = ((0x0000ff00UL & l) << 8);
                    uint32_t l_s3 = ((0x00ff0000UL & l) >> 8);
                    uint32_t l_s4 = ((0xff000000UL & l) >> 24);
                    l = l_s1 | l_s2 | l_s3 | l_s4;
                    b.M[i] = l;
                    _XF_SECURITY_PRINT("DEBUG: M[%d] =\t%08x (32b)\n", i, b.M[i]);
                } else if (i > (left >> 2)) {
                    // pad 1 not in this word, and no word to read.
                    b.M[i] = 0UL;
                } else {
                    // pad 1 byte in this word
                    uint32_t e = left & 3L;
                    if (e == 0) {
                        b.M[i] = 0x80000000UL;
                    } else if (e == 1) {
                        uint32_t l = msg_strm.read();
                        // XXX algorithm assumes big-endian.
                        l = ((0x000000ffUL & l) << 24);
                        b.M[i] = l | 0x00800000UL;
                    } else if (e == 2) {
                        uint32_t l = msg_strm.read();
                        // XXX algorithm assumes big-endian.
                        l = ((0x000000ffUL & l) << 24) | ((0x0000ff00UL & l) << 8);
                        b.M[i] = l | 0x00008000UL;
                    } else {
                        uint32_t l = msg_strm.read();
                        // XXX algorithm assumes big-endian.
                        l = ((0x000000ffUL & l) << 24) | ((0x0000ff00UL & l) << 8) | ((0x00ff0000UL & l) >> 8);
                        b.M[i] = l | 0x00000080UL;
                    }
                    _XF_SECURITY_PRINT("DEBUG: M[%d] =\t%08x (pad 1)\n", i, b.M[i]);
                }
            }
            // append L
            b.M[14] = (uint32_t)(0xffffffffUL & (L >> 32));
            b.M[15] = (uint32_t)(0xffffffffUL & (L));
            _XF_SECURITY_PRINT("DEBUG: M[%d] =\t%08x (append L)\n", 14, b.M[14]);
            _XF_SECURITY_PRINT("DEBUG: M[%d] =\t%08x (append L)\n", 15, b.M[15]);
            // emit
            blk_strm.write(b);
            _XF_SECURITY_PRINT("DEBUG: block sent\n");
        } else {
            // cannot append L.

            /// last but 1 block.
            SHA256Block b;
#pragma HLS array_partition variable = b.M complete
        // copy and pad 1
        LOOP_SHA256_GEN_COPY_TAIL_ONLY:
            for (int i = 0; i < 16; ++i) {
#pragma HLS pipeline II = 1
#pragma HLS loop_tripcount min = 16 max = 16
                if (i < (left >> 2)) {
                    // pad 1 byte not in this word
                    uint32_t l = msg_strm.read();
                    // XXX algorithm assumes big-endian.
                    uint32_t l_s1 = ((0x000000ffUL & l) << 24);
                    uint32_t l_s2 = ((0x0000ff00UL & l) << 8);
                    uint32_t l_s3 = ((0x00ff0000UL & l) >> 8);
                    uint32_t l_s4 = ((0xff000000UL & l) >> 24);
                    l = l_s1 | l_s2 | l_s3 | l_s4;
                    b.M[i] = l;
                    _XF_SECURITY_PRINT("DEBUG: M[%d] =\t%08x (32b)\n", i, b.M[i]);
                } else if (i > (left >> 2)) {
                    // pad 1 byte not in this word, and no msg word to read
                    b.M[i] = 0UL;
                } else {
                    // last in this word
                    uint32_t e = left & 3L;
                    if (e == 0) {
                        b.M[i] = 0x80000000UL;
                    } else if (e == 1) {
                        uint32_t l = msg_strm.read();
                        // XXX algorithm assumes big-endian.
                        l = ((0x000000ffUL & l) << 24);
                        b.M[i] = l | 0x00800000UL;
                    } else if (e == 2) {
                        uint32_t l = msg_strm.read();
                        // XXX algorithm assumes big-endian.
                        l = ((0x000000ffUL & l) << 24) | ((0x0000ff00UL & l) << 8);
                        b.M[i] = l | 0x00008000UL;
                    } else {
                        uint32_t l = msg_strm.read();
                        // XXX algorithm assumes big-endian.
                        l = ((0x000000ffUL & l) << 24) | ((0x0000ff00UL & l) << 8) | ((0x00ff0000UL & l) >> 8);
                        b.M[i] = l | 0x00000080UL;
                    }
                    _XF_SECURITY_PRINT("DEBUG: M[%d] =\t%08x (pad 1)\n", i, b.M[i]);
                }
            }
            // emit
            blk_strm.write(b);
            _XF_SECURITY_PRINT("DEBUG: block sent\n");

            /// last block.
            SHA256Block b1;
#pragma HLS array_partition variable = b1.M complete
        LOOP_SHA256_GEN_L_ONLY_BLK:
            for (int i = 0; i < 14; ++i) {
#pragma HLS unroll
                b1.M[i] = 0;
                _XF_SECURITY_PRINT("DEBUG: M[%d] =\t%08x (zero)\n", i, b1.M[i]);
            }
            // append L
            b1.M[14] = (uint32_t)(0xffffffffUL & (L >> 32));
            b1.M[15] = (uint32_t)(0xffffffffUL & (L));
            _XF_SECURITY_PRINT("DEBUG: M[%d] =\t%08x (append L)\n", 14, b1.M[14]);
            _XF_SECURITY_PRINT("DEBUG: M[%d] =\t%08x (append L)\n", 15, b1.M[15]);
            // emit
            blk_strm.write(b1);
            _XF_SECURITY_PRINT("DEBUG: block sent\n");
        }
    } // main loop
    end_nblk_strm.write(true);

} // preProcessing (32-bit ver)

/// @brief Generate 512bit processing blocks for SHA224/SHA256 (pipeline)
/// with const width.
/// The performance goal of this function is to yield a 512b block per cycle.
/// @param msg_strm the message being hashed.
/// @param len_strm the message length in byte.
/// @param end_len_strm that flag to signal end of input.
/// @param blk_strm the 512-bit hash block.
/// @param nblk_strm the number of hash block for this message.
/// @param end_nblk_strm end flag for number of hash block.
inline void preProcessing(hls::stream<ap_uint<64> >& msg_strm,
                          hls::stream<ap_uint<64> >& len_strm,
                          hls::stream<bool>& end_len_strm,
                          hls::stream<SHA256Block>& blk_strm,
                          hls::stream<uint64_t>& nblk_strm,
                          hls::stream<bool>& end_nblk_strm) {
LOOP_SHA256_GENENERATE_MAIN:
    for (bool end_flag = end_len_strm.read(); !end_flag; end_flag = end_len_strm.read()) {
        /// message length in byte.
        uint64_t len = len_strm.read();
        _XF_SECURITY_PRINT("DEBUG: working on a new message of %ld bytes\n", len);
        /// message length in bit.
        uint64_t L = 8 * len;
        /// total number blocks to digest.
        uint64_t blk_num = (len >> 6) + 1 + ((len & 0x3f) > 55);
        // inform digest function.
        nblk_strm.write(blk_num);
        end_nblk_strm.write(false);

    LOOP_SHA256_GEN_FULL_BLKS:
        for (uint64_t j = 0; j < uint64_t(len >> 6); ++j) {
#pragma HLS pipeline II = 8
#pragma HLS loop_tripcount min = 0 max = 1
            /// message block.
            SHA256Block b0;
#pragma HLS array_partition variable = b0.M complete // Allow concurrent access to the 16×32-bit words.

        // this block will hold 64 byte of message.
        LOOP_SHA256_GEN_ONE_FULL_BLK:
            for (int i = 0; i < 16; i += 2) {
                // Unroll across the packed 64-bit words for immediate big-endian conversion.
#pragma HLS unroll
                uint64_t ll = msg_strm.read().to_uint64();
                // low
                uint32_t l = ll & 0xffffffffUL;
                // XXX algorithm assumes big-endian.
                // 优化：将 endian-swap 拆分成多个较浅的组合逻辑，降低单周期路径深度
                uint32_t l_s1 = ((0x000000ffUL & l) << 24);
                uint32_t l_s2 = ((0x0000ff00UL & l) << 8);
                uint32_t l_s3 = ((0x00ff0000UL & l) >> 8);
                uint32_t l_s4 = ((0xff000000UL & l) >> 24);
                l = l_s1 | l_s2 | l_s3 | l_s4;
                b0.M[i] = l;
                _XF_SECURITY_PRINT("DEBUG: M[%d] =\t%08x (64bx8 low)\n", i, b0.M[i]);
                // high
                l = (ll >> 32) & 0xffffffffUL;
                // 优化：将 endian-swap 拆分成多个较浅的组合逻辑，降低单周期路径深度
                l_s1 = ((0x000000ffUL & l) << 24);
                l_s2 = ((0x0000ff00UL & l) << 8);
                l_s3 = ((0x00ff0000UL & l) >> 8);
                l_s4 = ((0xff000000UL & l) >> 24);
                l = l_s1 | l_s2 | l_s3 | l_s4;
                b0.M[i + 1] = l;
                _XF_SECURITY_PRINT("DEBUG: M[%d] =\t%08x (64bx8 high)\n", i + 1, b0.M[i + 1]);
            }
            // send block
            blk_strm.write(b0);
            _XF_SECURITY_PRINT("DEBUG: block sent\n");
            // shift the buffer. high will be zero.
        }

        /// number of bytes not in blocks yet.
        char left = (char)(len & 0x3fULL); // < 64

        _XF_SECURITY_PRINT("DEBUG: sent = %d, left = %d\n", int(len & (-1ULL ^ 0x3fULL)), (int)left);

        if (left == 0) {
            // end at block boundary, start with pad 1.

            /// last block
            SHA256Block b;
#pragma HLS array_partition variable = b.M complete
            // pad 1
            b.M[0] = 0x80000000UL;
            _XF_SECURITY_PRINT("DEBUG: M[0] =\t%08x (pad 1)\n", b.M[0]);
        // zero
        LOOP_SHA256_GEN_PAD_13_ZEROS:
            for (int i = 1; i < 14; ++i) {
#pragma HLS unroll
                b.M[i] = 0;
                _XF_SECURITY_PRINT("DEBUG: M[%d] =\t%08x (zero)\n", i, b.M[i]);
            }
            // append L
            b.M[14] = (uint32_t)(0xffffffffUL & (L >> 32));
            b.M[15] = (uint32_t)(0xffffffffUL & (L));
            _XF_SECURITY_PRINT("DEBUG: M[%d] =\t%08x (append L)\n", 14, b.M[14]);
            _XF_SECURITY_PRINT("DEBUG: M[%d] =\t%08x (append L)\n", 15, b.M[15]);
            // emit
            blk_strm.write(b);
            _XF_SECURITY_PRINT("DEBUG: block sent\n");
        } else {
            // can pad 1 and append L.

            // last message block.
            SHA256Block b;
#pragma HLS array_partition variable = b.M complete

        LOOP_SHA256_GEN_COPY_TAIL_PAD_ONE:
            for (int i = 0; i < ((left < 56) ? 7 : 8); ++i) {
                // Pipeline the tail copy to keep one 64-bit word per cycle throughput.
#pragma HLS pipeline
                if (i < (left >> 3)) {
                    // pad 1 not in this 64b word, and need to copy
                    uint64_t ll = msg_strm.read().to_uint64();
                    // low
                    uint32_t l = ll & 0xffffffffUL;
                    // 优化：将 endian-swap 拆分成多个较浅的组合逻辑，降低单周期路径深度
                    uint32_t l_s1 = ((0x000000ffUL & l) << 24);
                    uint32_t l_s2 = ((0x0000ff00UL & l) << 8);
                    uint32_t l_s3 = ((0x00ff0000UL & l) >> 8);
                    uint32_t l_s4 = ((0xff000000UL & l) >> 24);
                    l = l_s1 | l_s2 | l_s3 | l_s4;
                    b.M[i * 2] = l;
                    _XF_SECURITY_PRINT("DEBUG: M[%d] =\t%08x (64b low)\n", i * 2, b.M[i * 2]);
                    // high
                    l = (ll >> 32) & 0xffffffffUL;
                    // 优化：将 endian-swap 拆分成多个较浅的组合逻辑，降低单周期路径深度
                    l_s1 = ((0x000000ffUL & l) << 24);
                    l_s2 = ((0x0000ff00UL & l) << 8);
                    l_s3 = ((0x00ff0000UL & l) >> 8);
                    l_s4 = ((0xff000000UL & l) >> 24);
                    l = l_s1 | l_s2 | l_s3 | l_s4;
                    b.M[i * 2 + 1] = l;
                    _XF_SECURITY_PRINT("DEBUG: M[%d] =\t%08x (64b high)\n", i * 2 + 1, b.M[i * 2 + 1]);
                } else if (i > (left >> 3)) {
                    // pad 1 not in this 64b word, and no word to read.
                    b.M[i * 2] = 0UL;
                    _XF_SECURITY_PRINT("DEBUG: M[%d] =\t%08x (zero)\n", i * 2, b.M[i * 2]);
                    b.M[i * 2 + 1] = 0UL;
                    _XF_SECURITY_PRINT("DEBUG: M[%d] =\t%08x (zero)\n", i * 2 + 1, b.M[i * 2 + 1]);
                } else {
                    // pad 1 byte in this 64b word
                    if ((left & 4) == 0) {
                        // left in low 32b
                        uint32_t e = left & 3L;
                        if (e == 0) {
                            b.M[i * 2] = 0x80000000UL;
                        } else if (e == 1) {
                            uint32_t l = msg_strm.read().to_uint64() & 0xffffffffUL;
                            // 优化：将 endian-swap 拆分成多个较浅的组合逻辑，降低单周期路径深度
                            uint32_t l_s1 = ((0x000000ffUL & l) << 24);
                            l = l_s1;
                            b.M[i * 2] = l | 0x00800000UL;
                        } else if (e == 2) {
                            uint32_t l = msg_strm.read().to_uint64() & 0xffffffffUL;
                            uint32_t l_s1 = ((0x000000ffUL & l) << 24);
                            uint32_t l_s2 = ((0x0000ff00UL & l) << 8);
                            l = l_s1 | l_s2;
                            b.M[i * 2] = l | 0x00008000UL;
                        } else {
                            uint32_t l = msg_strm.read().to_uint64() & 0xffffffffUL;
                            uint32_t l_s1 = ((0x000000ffUL & l) << 24);
                            uint32_t l_s2 = ((0x0000ff00UL & l) << 8);
                            uint32_t l_s3 = ((0x00ff0000UL & l) >> 8);
                            l = l_s1 | l_s2 | l_s3;
                            b.M[i * 2] = l | 0x00000080UL;
                        }
                        _XF_SECURITY_PRINT("DEBUG: M[%d] =\t%08x (pad 1)\n", i * 2, b.M[i * 2]);
                        // high
                        b.M[i * 2 + 1] = 0UL;
                        _XF_SECURITY_PRINT("DEBUG: M[%d] =\t%08x (zero)\n", i * 2 + 1, b.M[i * 2 + 1]);
                    } else {
                        // left in high 32b
                        uint64_t ll = msg_strm.read().to_uint64();
                        // low 32b
                        uint32_t l = ll & 0xffffffffUL;
                        // 优化：将 endian-swap 拆分成多个较浅的组合逻辑，降低单周期路径深度
                        uint32_t l_s1 = ((0x000000ffUL & l) << 24);
                        uint32_t l_s2 = ((0x0000ff00UL & l) << 8);
                        uint32_t l_s3 = ((0x00ff0000UL & l) >> 8);
                        uint32_t l_s4 = ((0xff000000UL & l) >> 24);
                        l = l_s1 | l_s2 | l_s3 | l_s4;
                        b.M[i * 2] = l;
                        _XF_SECURITY_PRINT("DEBUG: M[%d] =\t%08x (64b low)\n", i * 2, b.M[i * 2]);
                        // high 32b
                        l = (ll >> 32) & 0xffffffffUL;
                        uint32_t e = left & 3L;
                        if (e == 0) {
                            b.M[i * 2 + 1] = 0x80000000UL;
                        } else if (e == 1) {
                            // 优化：将 endian-swap 拆分成多个较浅的组合逻辑，降低单周期路径深度
                            uint32_t l_s1h = ((0x000000ffUL & l) << 24);
                            l = l_s1h;
                            b.M[i * 2 + 1] = l | 0x00800000UL;
                        } else if (e == 2) {
                            uint32_t l_s1h = ((0x000000ffUL & l) << 24);
                            uint32_t l_s2h = ((0x0000ff00UL & l) << 8);
                            l = l_s1h | l_s2h;
                            b.M[i * 2 + 1] = l | 0x00008000UL;
                        } else {
                            uint32_t l_s1h = ((0x000000ffUL & l) << 24);
                            uint32_t l_s2h = ((0x0000ff00UL & l) << 8);
                            uint32_t l_s3h = ((0x00ff0000UL & l) >> 8);
                            l = l_s1h | l_s2h | l_s3h;
                            b.M[i * 2 + 1] = l | 0x00000080UL;
                        }
                        _XF_SECURITY_PRINT("DEBUG: M[%d] =\t%08x (pad 1)\n", i * 2 + 1, b.M[i * 2 + 1]);
                    }
                }
            }

            if (left < 56) {
                // append L
                b.M[14] = (uint32_t)(0xffffffffUL & (L >> 32));
                b.M[15] = (uint32_t)(0xffffffffUL & (L));
                _XF_SECURITY_PRINT("DEBUG: M[%d] =\t%08x (append L)\n", 14, b.M[14]);
                _XF_SECURITY_PRINT("DEBUG: M[%d] =\t%08x (append L)\n", 15, b.M[15]);

                blk_strm.write(b);
                _XF_SECURITY_PRINT("DEBUG: block sent\n");
            } else {
                // send block without L
                blk_strm.write(b);
                _XF_SECURITY_PRINT("DEBUG: block sent\n");

                /// last block.
                SHA256Block b1;
#pragma HLS array_partition variable = b1.M complete
            LOOP_SHA256_GEN_L_ONLY_BLK:
                for (int i = 0; i < 14; ++i) {
#pragma HLS unroll
                    b1.M[i] = 0;
                    _XF_SECURITY_PRINT("DEBUG: M[%d] =\t%08x (zero)\n", i, b1.M[i]);
                }
                // append L
                b1.M[14] = (uint32_t)(0xffffffffUL & (L >> 32));
                b1.M[15] = (uint32_t)(0xffffffffUL & (L));
                _XF_SECURITY_PRINT("DEBUG: M[%d] =\t%08x (append L)\n", 14, b1.M[14]);
                _XF_SECURITY_PRINT("DEBUG: M[%d] =\t%08x (append L)\n", 15, b1.M[15]);

                blk_strm.write(b1);
                _XF_SECURITY_PRINT("DEBUG: block sent\n");
            } // left < 56
        }
    } // main loop
    end_nblk_strm.write(true);

} // preProcessing (64bit ver)

/// @brief Stage 1: Message Schedule Pipeline
/// Generates W[0..63] from input block and streams them out
inline void sha256_w_schedule(hls::stream<SHA256Block>& blk_strm,
                              hls::stream<uint64_t>& nblk_in_strm,
                              hls::stream<bool>& end_nblk_in_strm,
                              hls::stream<uint32_t>& wt_strm,
                              hls::stream<uint64_t>& nblk_out_strm,
                              hls::stream<bool>& end_nblk_out_strm) {
W_SCHEDULE_MAIN:
    for (bool end_flag = end_nblk_in_strm.read(); !end_flag; end_flag = end_nblk_in_strm.read()) {
        // 架构优化：提前读取blk_num并发送控制信号，让DIGEST_UPDATE更早启动
        uint64_t blk_num = nblk_in_strm.read();

        // 立即发送控制信号，无需等待读取block
        nblk_out_strm.write(blk_num);
        end_nblk_out_strm.write(false); // Signal this message is starting (not end yet)

    W_SCHEDULE_NBLK:
        for (uint64_t n = 0; n < blk_num; ++n) {
#pragma HLS loop_tripcount min = 1 max = 1

            // 方案1优化：读取block后立即准备处理，无需等待
            SHA256Block blk = blk_strm.read();
#pragma HLS array_partition variable = blk.M complete

            uint32_t W[16];
#pragma HLS array_partition variable = W complete

        W_SCHEDULE_64_ROUNDS:
            for (short t = 0; t < 64; t++) {
#pragma HLS pipeline II = 1
#pragma HLS dependence variable = W inter false
#pragma HLS loop_tripcount min = 64 max = 64

                const short t_mod = t & 0xf;
                uint32_t Wt;

                if (t < 16) {
                    // 优化：t<16时直接使用blk.M[t]，第一个Wt值可以立即输出
                    // 这些值无依赖，可以立即让DIGEST_UPDATE开始处理
                    Wt = blk.M[t];
                } else {
                    // t>=16：需要计算，但有流水线优化，依赖已被克服
                    const uint32_t w_t_15 = W[(t_mod + 1) & 0xf];
                    const uint32_t w_t_2 = W[(t_mod + 14) & 0xf];
                    const uint32_t w_t_16 = W[t_mod];
                    const uint32_t w_t_7 = W[(t_mod + 9) & 0xf];

                    // 优化：SSIG0和SSIG1可以并行计算，因为它们没有依赖
                    uint32_t s0 = SSIG0(w_t_15);
                    uint32_t s1 = SSIG1(w_t_2);
                    // 优化：sum1和sum2可以并行计算
                    uint32_t sum1 = s1 + w_t_7;
                    uint32_t sum2 = s0 + w_t_16;
                    Wt = sum1 + sum2;
                }

                W[t_mod] = Wt;
                // 优化：立即输出Wt值，配合depth=256的wt_strm，DIGEST_UPDATE可以立即开始处理
                // 当W[0..3]输出后，DIGEST_UPDATE的第一个group就可以开始
                wt_strm.write(Wt);
            }
        }
    }
    end_nblk_out_strm.write(true);
}

/// @brief Stage 2: Digest Update Pipeline
/// Consumes W stream and computes hash
template <int h_width>
void sha256_digest_update(hls::stream<uint32_t>& wt_strm,
                          hls::stream<uint64_t>& nblk_strm,
                          hls::stream<bool>& end_nblk_strm,
                          hls::stream<ap_uint<h_width> >& hash_strm,
                          hls::stream<bool>& end_hash_strm) {
    XF_SECURITY_STATIC_ASSERT((h_width == 256) || (h_width == 224),
                              "Unsupported hash stream width, must be 224 or 256");

    static const uint32_t K[64] = {
        0x428a2f98UL, 0x71374491UL, 0xb5c0fbcfUL, 0xe9b5dba5UL, 0x3956c25bUL, 0x59f111f1UL, 0x923f82a4UL, 0xab1c5ed5UL,
        0xd807aa98UL, 0x12835b01UL, 0x243185beUL, 0x550c7dc3UL, 0x72be5d74UL, 0x80deb1feUL, 0x9bdc06a7UL, 0xc19bf174UL,
        0xe49b69c1UL, 0xefbe4786UL, 0x0fc19dc6UL, 0x240ca1ccUL, 0x2de92c6fUL, 0x4a7484aaUL, 0x5cb0a9dcUL, 0x76f988daUL,
        0x983e5152UL, 0xa831c66dUL, 0xb00327c8UL, 0xbf597fc7UL, 0xc6e00bf3UL, 0xd5a79147UL, 0x06ca6351UL, 0x14292967UL,
        0x27b70a85UL, 0x2e1b2138UL, 0x4d2c6dfcUL, 0x53380d13UL, 0x650a7354UL, 0x766a0abbUL, 0x81c2c92eUL, 0x92722c85UL,
        0xa2bfe8a1UL, 0xa81a664bUL, 0xc24b8b70UL, 0xc76c51a3UL, 0xd192e819UL, 0xd6990624UL, 0xf40e3585UL, 0x106aa070UL,
        0x19a4c116UL, 0x1e376c08UL, 0x2748774cUL, 0x34b0bcb5UL, 0x391c0cb3UL, 0x4ed8aa4aUL, 0x5b9cca4fUL, 0x682e6ff3UL,
        0x748f82eeUL, 0x78a5636fUL, 0x84c87814UL, 0x8cc70208UL, 0x90befffaUL, 0xa4506cebUL, 0xbef9a3f7UL, 0xc67178f2UL};
#pragma HLS array_partition variable = K complete
#pragma HLS bind_storage variable = K type = rom_1p impl = lutram

DIGEST_UPDATE_MAIN:
    for (bool end_flag = end_nblk_strm.read(); !end_flag; end_flag = end_nblk_strm.read()) {
        // 架构优化：立即初始化H[8]，不等待blk_num，减少启动延迟
        // H[8]的初始化值与blk_num无关，可以提前执行
        uint32_t H[8];
#pragma HLS array_partition variable = H complete

        if (h_width == 224) {
            H[0] = 0xc1059ed8UL;
            H[1] = 0x367cd507UL;
            H[2] = 0x3070dd17UL;
            H[3] = 0xf70e5939UL;
            H[4] = 0xffc00b31UL;
            H[5] = 0x68581511UL;
            H[6] = 0x64f98fa7UL;
            H[7] = 0xbefa4fa4UL;
        } else {
            H[0] = 0x6a09e667UL;
            H[1] = 0xbb67ae85UL;
            H[2] = 0x3c6ef372UL;
            H[3] = 0xa54ff53aUL;
            H[4] = 0x510e527fUL;
            H[5] = 0x9b05688cUL;
            H[6] = 0x1f83d9abUL;
            H[7] = 0x5be0cd19UL;
        }

        // 现在读取blk_num（H已经初始化好，可以与读取blk_num并行）
        uint64_t blk_num = nblk_strm.read();

    DIGEST_UPDATE_NBLK:
        for (uint64_t n = 0; n < blk_num; ++n) {
#pragma HLS loop_tripcount min = 1 max = 1

            // 方案1优化：提前初始化状态，减少循环启动延迟
            uint32_t a = H[0];
            uint32_t b = H[1];
            uint32_t c = H[2];
            uint32_t d = H[3];
            uint32_t e = H[4];
            uint32_t f = H[5];
            uint32_t g = H[6];
            uint32_t h = H[7];

        DIGEST_UPDATE_16_GROUPS:
            for (short group = 0; group < 16; group++) {
#pragma HLS pipeline II = 4
#pragma HLS loop_tripcount min = 16 max = 16

                short t_base = group * 4;
                uint32_t Wt0 = wt_strm.read();
                uint32_t Wt1 = wt_strm.read();
                uint32_t Wt2 = wt_strm.read();
                uint32_t Wt3 = wt_strm.read();

                // Save current state before 4-round processing
                uint32_t a_in = a, b_in = b, c_in = c, d_in = d;
                uint32_t e_in = e, f_in = f, g_in = g, h_in = h;

                // ===== Round 0 (优化：拆分关键路径，使用流水线寄存器) =====
                uint32_t bsig1_e0 = BSIG1(e_in);
                uint32_t ch_efg0 = CH(e_in, f_in, g_in);
                uint32_t wt_kt0 = Wt0 + K[t_base + 0];
#pragma HLS latency min = 1 max = 1
                uint32_t h_bsig1_0 = h_in + bsig1_e0; // Stage 1: 第一个加法
#pragma HLS latency min = 1 max = 1
                uint32_t t1_partial_0 = h_bsig1_0 + ch_efg0; // Stage 2: 第二个加法
#pragma HLS latency min = 1 max = 1
                uint32_t T1_0 = t1_partial_0 + wt_kt0; // Stage 3: 第三个加法

                uint32_t bsig0_a0 = BSIG0(a_in);
                uint32_t maj_abc0 = MAJ(a_in, b_in, c_in);
#pragma HLS latency min = 1 max = 1
                uint32_t T2_0 = bsig0_a0 + maj_abc0; // Stage 2: 并行计算

#pragma HLS latency min = 1 max = 1
                uint32_t a1 = T1_0 + T2_0; // Stage 4: 最终a1计算
                uint32_t e1 = d_in + T1_0; // Stage 4: 最终e1计算（使用T1_0从Stage 3）

                // ===== Round 1 (继续流水线化) =====
                uint32_t bsig1_e1 = BSIG1(e1);
                uint32_t ch_efg1 = CH(e1, e_in, f_in);
                uint32_t wt_kt1 = Wt1 + K[t_base + 1];
#pragma HLS latency min = 1 max = 1
                uint32_t h_bsig1_1 = g_in + bsig1_e1;
#pragma HLS latency min = 1 max = 1
                uint32_t t1_partial_1 = h_bsig1_1 + ch_efg1;
#pragma HLS latency min = 1 max = 1
                uint32_t T1_1 = t1_partial_1 + wt_kt1;

                uint32_t bsig0_a1 = BSIG0(a1);
                uint32_t maj_abc1 = MAJ(a1, a_in, b_in);
#pragma HLS latency min = 1 max = 1
                uint32_t T2_1 = bsig0_a1 + maj_abc1;

#pragma HLS latency min = 1 max = 1
                uint32_t a2 = T1_1 + T2_1;
                uint32_t e2 = c_in + T1_1;

                // ===== Round 2 =====
                uint32_t bsig1_e2 = BSIG1(e2);
                uint32_t ch_efg2 = CH(e2, e1, e_in);
                uint32_t wt_kt2 = Wt2 + K[t_base + 2];
#pragma HLS latency min = 1 max = 1
                uint32_t h_bsig1_2 = f_in + bsig1_e2;
#pragma HLS latency min = 1 max = 1
                uint32_t t1_partial_2 = h_bsig1_2 + ch_efg2;
#pragma HLS latency min = 1 max = 1
                uint32_t T1_2 = t1_partial_2 + wt_kt2;

                uint32_t bsig0_a2 = BSIG0(a2);
                uint32_t maj_abc2 = MAJ(a2, a1, a_in);
#pragma HLS latency min = 1 max = 1
                uint32_t T2_2 = bsig0_a2 + maj_abc2;

#pragma HLS latency min = 1 max = 1
                uint32_t a3 = T1_2 + T2_2;
                uint32_t e3 = b_in + T1_2;

                // ===== Round 3 =====
                uint32_t bsig1_e3 = BSIG1(e3);
                uint32_t ch_efg3 = CH(e3, e2, e1);
                uint32_t wt_kt3 = Wt3 + K[t_base + 3];
#pragma HLS latency min = 1 max = 1
                uint32_t h_bsig1_3 = e_in + bsig1_e3;
#pragma HLS latency min = 1 max = 1
                uint32_t t1_partial_3 = h_bsig1_3 + ch_efg3;
#pragma HLS latency min = 1 max = 1
                uint32_t T1_3 = t1_partial_3 + wt_kt3;

                uint32_t bsig0_a3 = BSIG0(a3);
                uint32_t maj_abc3 = MAJ(a3, a2, a1);
#pragma HLS latency min = 1 max = 1
                uint32_t T2_3 = bsig0_a3 + maj_abc3;

#pragma HLS latency min = 1 max = 1
                uint32_t a4 = T1_3 + T2_3;
                uint32_t e4 = a_in + T1_3;

                // ===== Update state after 4 rounds =====
                // 4-round rotation: (a,b,c,d,e,f,g,h) -> (a4,a3,a2,a1,e4,e3,e2,e1)
                a = a4;
                b = a3;
                c = a2;
                d = a1;
                e = e4;
                f = e3;
                g = e2;
                h = e1;
            }

            // H accumulation (优化：展开为8个独立的并行加法，消除循环开销)
            H[0] += a;
            H[1] += b;
            H[2] += c;
            H[3] += d;
            H[4] += e;
            H[5] += f;
            H[6] += g;
            H[7] += h;
        }

        // Output hash (优化：完全展开循环，并行执行所有转换)
        if (h_width == 224) {
            ap_uint<224> w224;
            // 展开循环，并行处理所有7个字
            for (short i = 0; i < 7; ++i) {
#pragma HLS UNROLL
                uint32_t l = H[i];
                // 优化：并行提取所有字节
                uint8_t t0 = (l >> 24) & 0xff;
                uint8_t t1 = (l >> 16) & 0xff;
                uint8_t t2 = (l >> 8) & 0xff;
                uint8_t t3 = l & 0xff;
                w224.range(32 * i + 31, 32 * i) =
                    ((uint32_t)t0) | ((uint32_t)t1 << 8) | ((uint32_t)t2 << 16) | ((uint32_t)t3 << 24);
            }
            hash_strm.write(w224);
        } else {
            ap_uint<256> w256;
            // 展开循环，并行处理所有8个字
            for (short i = 0; i < 8; ++i) {
#pragma HLS UNROLL
                uint32_t l = H[i];
                // 优化：并行提取所有字节
                uint8_t t0 = (l >> 24) & 0xff;
                uint8_t t1 = (l >> 16) & 0xff;
                uint8_t t2 = (l >> 8) & 0xff;
                uint8_t t3 = l & 0xff;
                w256.range(32 * i + 31, 32 * i) =
                    ((uint32_t)t0) | ((uint32_t)t1 << 8) | ((uint32_t)t2 << 16) | ((uint32_t)t3 << 24);
            }
            hash_strm.write(w256);
        }
        end_hash_strm.write(false);
    }
    end_hash_strm.write(true);
}

/// @brief Top-level dataflow wrapper for 2-stage pipeline
template <int h_width>
void sha256Digest_merged(hls::stream<uint64_t>& nblk_strm,
                         hls::stream<bool>& end_nblk_strm,
                         hls::stream<SHA256Block>& blk_strm,
                         hls::stream<ap_uint<h_width> >& hash_strm,
                         hls::stream<bool>& end_hash_strm) {
#pragma HLS dataflow

    // 方案1优化：增加wt_strm depth到64，允许DIGEST_UPDATE等待更多Wt值，减少backpressure
    // 对于3个block的场景，64可以缓冲更多Wt值，让W_SCHEDULE和DIGEST_UPDATE更好地并行
    hls::stream<uint32_t> wt_strm("wt_strm");
#pragma HLS stream variable = wt_strm depth = 256
#pragma HLS bind_storage variable = wt_strm type = fifo impl = bram

    hls::stream<uint64_t> nblk_dup_strm("nblk_dup_strm");
#pragma HLS stream variable = nblk_dup_strm depth = 8

    hls::stream<bool> end_nblk_dup_strm("end_nblk_dup_strm");
#pragma HLS stream variable = end_nblk_dup_strm depth = 8

    // Stage 1: W Schedule
    sha256_w_schedule(blk_strm, nblk_strm, end_nblk_strm, wt_strm, nblk_dup_strm, end_nblk_dup_strm);

    // Stage 2: Digest Update
    sha256_digest_update<h_width>(wt_strm, nblk_dup_strm, end_nblk_dup_strm, hash_strm, end_hash_strm);
}

/// @brief SHA-256/224 implementation top overload for ap_uint input.
/// @tparam m_width the input message stream width.
/// @tparam h_width the output hash stream width.
/// @param msg_strm the message being hashed.
/// @param len_strm the length message being hashed in byte.
/// @param end_len_strm end flag stream of input, one per message.
/// @param hash_strm the result.
/// @param end_hash_strm end falg stream of output, one per hash.
template <int m_width, int h_width>
inline void sha256_top(hls::stream<ap_uint<m_width> >& msg_strm,
                       hls::stream<ap_uint<64> >& len_strm,
                       hls::stream<bool>& end_len_strm,
                       hls::stream<ap_uint<h_width> >& hash_strm,
                       hls::stream<bool>& end_hash_strm) {
#pragma HLS DATAFLOW

    // Stage 1: Preprocessing (optimized for max 3 blocks)
    hls::stream<SHA256Block> blk_strm("blk_strm");
#pragma HLS STREAM variable = blk_strm depth = 256
#pragma HLS RESOURCE variable = blk_strm core = FIFO_BRAM

    hls::stream<uint64_t> nblk_strm("nblk_strm");
#pragma HLS STREAM variable = nblk_strm depth = 8

    hls::stream<bool> end_nblk_strm("end_nblk_strm");
#pragma HLS STREAM variable = end_nblk_strm depth = 8

    preProcessing(msg_strm, len_strm, end_len_strm, blk_strm, nblk_strm, end_nblk_strm);

    // Stage 2: Merged Digest (combines message schedule and digest)
    sha256Digest_merged<h_width>(nblk_strm, end_nblk_strm, blk_strm, hash_strm, end_hash_strm);
}

} // namespace internal

/// @brief SHA-224 algorithm with ap_uint stream input and output.
/// @tparam m_width the input message stream width, currently only 32 allowed.
/// @param msg_strm the message being hashed.
/// @param len_strm the length message being hashed.
/// @param end_len_strm the flag for end of message length input.
/// @param hash_strm the result.
/// @param end_hash_strm the flag for end of hash output.
template <int m_width>
void sha224(hls::stream<ap_uint<m_width> >& msg_strm,      // in
            hls::stream<ap_uint<64> >& len_strm,           // in
            hls::stream<bool>& end_len_strm,               // in
            hls::stream<ap_uint<224> >& hash_strm,         // out
            hls::stream<bool>& end_hash_strm) {            // out
    internal::sha256_top(msg_strm, len_strm, end_len_strm, // in
                         hash_strm, end_hash_strm);        // out
}

/// @brief SHA-256 algorithm with ap_uint stream input and output.
/// @tparam m_width the input message stream width, currently only 32 allowed.
/// @param msg_strm the message being hashed.
/// @param len_strm the length message being hashed.
/// @param end_len_strm the flag for end of message length input.
/// @param hash_strm the result.
/// @param end_hash_strm the flag for end of hash output.
template <int m_width>
void sha256(hls::stream<ap_uint<m_width> >& msg_strm,      // in
            hls::stream<ap_uint<64> >& len_strm,           // in
            hls::stream<bool>& end_len_strm,               // in
            hls::stream<ap_uint<256> >& hash_strm,         // out
            hls::stream<bool>& end_hash_strm) {            // out
    internal::sha256_top(msg_strm, len_strm, end_len_strm, // in
                         hash_strm, end_hash_strm);        // out
}

} // namespace security
} // namespace xf

// Clean up macros.
#undef ROTR
#undef ROTL
#undef SHR
#undef CH
#undef MAJ
#undef BSIG0
#undef BSIG1
#undef SSIG0
#undef SSIG1

#undef _XF_SECURITY_PRINT
#undef _XF_SECURITY_VOID_CAST

#endif // XF_SECURITY_SHA2_H
// -*- cpp -*-
// vim: ts=8:sw=2:sts=2:ft=cpp
