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

struct Sha256RoundState {
    uint32_t a;
    uint32_t b;
    uint32_t c;
    uint32_t d;
    uint32_t e;
    uint32_t f;
    uint32_t g;
    uint32_t h;
};

struct Sha256RoundPrecalc {
    uint32_t bsig1_e;
    uint32_t ch_val;
    uint32_t bsig0_a;
    uint32_t maj_val;
};

static inline Sha256RoundPrecalc sha256_make_precalc(const Sha256RoundState& state) {
#pragma HLS INLINE
    Sha256RoundPrecalc precalc;
#pragma HLS aggregate variable = precalc compact = bit
    precalc.bsig1_e = BSIG1(state.e);
    precalc.ch_val = CH(state.e, state.f, state.g);
    precalc.bsig0_a = BSIG0(state.a);
    precalc.maj_val = MAJ(state.a, state.b, state.c);
    return precalc;
}

static inline Sha256RoundState sha256_apply_round(const Sha256RoundState& curr_state,
                                                  const Sha256RoundPrecalc& precalc,
                                                  uint32_t W_cur,
                                                  uint32_t K_cur) {
#pragma HLS INLINE
    Sha256RoundState next_state;
#pragma HLS aggregate variable = next_state compact = bit
    uint32_t pair_h = curr_state.h + precalc.bsig1_e;
#pragma HLS BIND_OP variable = pair_h op = add impl = dsp
    uint32_t sum_kw = W_cur + K_cur;
#pragma HLS BIND_OP variable = sum_kw op = add impl = dsp
    uint32_t pair_kw = precalc.ch_val + sum_kw;
#pragma HLS BIND_OP variable = pair_kw op = add impl = dsp
    uint32_t T1 = pair_h + pair_kw;
#pragma HLS BIND_OP variable = T1 op = add impl = dsp
    uint32_t e_next = curr_state.d + T1;
#pragma HLS BIND_OP variable = e_next op = add impl = dsp
    uint32_t T2 = precalc.bsig0_a + precalc.maj_val;
#pragma HLS BIND_OP variable = T2 op = add impl = dsp
    uint32_t a_next = T1 + T2;
#pragma HLS BIND_OP variable = a_next op = add impl = dsp

    next_state.h = curr_state.g;
    next_state.g = curr_state.f;
    next_state.f = curr_state.e;
    next_state.e = e_next;
    next_state.d = curr_state.c;
    next_state.c = curr_state.b;
    next_state.b = curr_state.a;
    next_state.a = a_next;
    return next_state;
}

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
        /// message length in byte.
        uint64_t len = len_strm.read();
        /// message length in bit.
        uint64_t L = 8 * len;
        /// total number blocks to digest.
        uint64_t blk_num = (len >> 6) + 1 + ((len & 0x3f) > 55);
        // inform digest function.
        nblk_strm.write(blk_num);
        end_nblk_strm.write(false);

    LOOP_SHA256_GEN_FULL_BLKS:
        for (uint64_t j = 0; j < uint64_t(len >> 6); ++j) {
            // Restore outer pipeline to target II = 16
#pragma HLS pipeline II = 16
#pragma HLS loop_tripcount min = 0 max = 1
            /// message block.
            SHA256Block b0;
#pragma HLS array_partition variable = b0.M complete // Provide parallel access to all 16 message words.
        // this block will hold 64 byte of message.
        LOOP_SHA256_GEN_ONE_FULL_BLK:
            for (int i = 0; i < 16; ++i) {
#pragma HLS unroll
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
                // Stream the remaining words while sustaining one word per cycle.
#pragma HLS pipeline
                if (i < (left >> 2)) {
                    uint32_t l = msg_strm.read();
                    // pad 1 byte not in this word
                    // XXX algorithm assumes big-endian.
                    // 优化：将 endian-swap 拆分成多个较浅的组合逻辑，降低单周期路径深度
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
                    // 优化：将 endian-swap 拆分成多个较浅的组合逻辑，降低单周期路径深度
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

/// @brief MERGED Digest and Message Schedule function.
/// EXTREME LOGIC DECOMPOSITION - breaks all complex operations into basic components
template <int h_width>
void sha256Digest_merged(hls::stream<uint64_t>& nblk_strm,
                         hls::stream<bool>& end_nblk_strm,
                         hls::stream<SHA256Block>& blk_strm,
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

LOOP_SHA256_DIGEST_MAIN:
    for (bool end_flag = end_nblk_strm.read(); !end_flag; end_flag = end_nblk_strm.read()) {
        uint64_t blk_num = nblk_strm.read();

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

    LOOP_SHA256_DIGEST_NBLK:
        for (uint64_t n = 0; n < blk_num; ++n) {
#pragma HLS loop_tripcount min = 1 max = 1

            SHA256Block blk = blk_strm.read();
#pragma HLS array_partition variable = blk.M complete

            uint32_t W[16];
#pragma HLS array_partition variable = W complete

            uint32_t a = H[0];
            uint32_t b = H[1];
            uint32_t c = H[2];
            uint32_t d = H[3];
            uint32_t e = H[4];
            uint32_t f = H[5];
            uint32_t g = H[6];
            uint32_t h = H[7];

        LOOP_SHA256_UPDATE_MERGED:
            for (short t_base = 0; t_base < 64; t_base += 2) {
#pragma HLS pipeline II = 2
#pragma HLS dependence variable = W inter false

                // --- Declare variables for TWO rounds ---
                uint32_t Wt0, Wt1;
                uint32_t T1_0, T2_0, T1_1, T2_1;

                // --- ROUND t0 = t_base ---
                const short t0 = t_base;
                const short t0_mod = t0 & 0xf;

                // Calculate Wt0
                if (t0 < 16) { 
                    Wt0 = blk.M[t0]; 
                } else {
                    const uint32_t w_t0_15 = W[(t0_mod + 1) & 0xf];
                    const uint32_t w_t0_2  = W[(t0_mod + 14) & 0xf];
                    const uint32_t w_t0_16 = W[t0_mod];
                    const uint32_t w_t0_7  = W[(t0_mod + 9) & 0xf];
                    
                    uint32_t s0_0 = SSIG0(w_t0_15); 
                    uint32_t s1_0 = SSIG1(w_t0_2);
                    uint32_t sum1_0 = s1_0 + w_t0_7; 
                    uint32_t sum2_0 = s0_0 + w_t0_16;
                    Wt0 = sum1_0 + sum2_0;
                }
                W[t0_mod] = Wt0; // Update W immediately

                // Calculate T1_0 components (optimized adder tree)
                const uint32_t Kt0 = K[t0];
                uint32_t bsig1_e0 = BSIG1(e);
                uint32_t ch_efg0 = CH(e, f, g);
                uint32_t T1_0_term1 = h + bsig1_e0;      // State dependent part 1
                uint32_t T1_0_term2 = ch_efg0 + Kt0;     // State/Const dependent part 2
                uint32_t T1_0_sum_terms = T1_0_term1 + T1_0_term2;
                T1_0 = T1_0_sum_terms + Wt0;             // Add Wt0 last

                // Calculate T2_0 components
                uint32_t bsig0_a0 = BSIG0(a);
                uint32_t maj_abc0 = MAJ(a, b, c);
                T2_0 = bsig0_a0 + maj_abc0;

                // --- Calculate intermediate state after t0 ---
                uint32_t a_mid = T1_0 + T2_0;
                uint32_t b_mid = a;
                uint32_t c_mid = b;
                uint32_t d_mid = c;
                uint32_t e_mid = d + T1_0;
                uint32_t f_mid = e;
                uint32_t g_mid = f;
                uint32_t h_mid = g;

                // --- ROUND t1 = t_base + 1 ---
                const short t1 = t_base + 1;
                const short t1_mod = t1 & 0xf;

                // Calculate Wt1 (reads potentially updated W)
                if (t1 < 16) { 
                    Wt1 = blk.M[t1]; 
                } else {
                    // Critical Reads: Ensure correct values from W are used
                    const uint32_t w_t1_15 = W[(t1_mod + 1) & 0xf];
                    const uint32_t w_t1_2  = W[(t1_mod + 14) & 0xf];
                    const uint32_t w_t1_16 = W[t1_mod];
                    const uint32_t w_t1_7  = W[(t1_mod + 9) & 0xf];
                    
                    uint32_t s0_1 = SSIG0(w_t1_15); 
                    uint32_t s1_1 = SSIG1(w_t1_2);
                    uint32_t sum1_1 = s1_1 + w_t1_7; 
                    uint32_t sum2_1 = s0_1 + w_t1_16;
                    Wt1 = sum1_1 + sum2_1;
                }
                W[t1_mod] = Wt1; // Update W for t1

                // Calculate T1_1 components using intermediate state
                const uint32_t Kt1 = K[t1];
                uint32_t bsig1_e1 = BSIG1(e_mid); // Use e_mid
                uint32_t ch_efg1 = CH(e_mid, f_mid, g_mid); // Use mid states
                uint32_t T1_1_term1 = h_mid + bsig1_e1;
                uint32_t T1_1_term2 = ch_efg1 + Kt1;
                uint32_t T1_1_sum_terms = T1_1_term1 + T1_1_term2;
                T1_1 = T1_1_sum_terms + Wt1;

                // Calculate T2_1 components using intermediate state
                uint32_t bsig0_a1 = BSIG0(a_mid); // Use a_mid
                uint32_t maj_abc1 = MAJ(a_mid, b_mid, c_mid); // Use mid states
                T2_1 = bsig0_a1 + maj_abc1;

                // --- Final State Update for the iteration ---
                a = T1_1 + T2_1;
                b = a_mid;
                c = b_mid;
                d = c_mid;
                e = d_mid + T1_1;
                f = e_mid;
                g = f_mid;
                h = g_mid;
            } // end loop t_base

            // H accumulation (optimized - unrolled)
            H[0] += a;
            H[1] += b;
            H[2] += c;
            H[3] += d;
            H[4] += e;
            H[5] += f;
            H[6] += g;
            H[7] += h;
        }

        // Emit digest (unchanged)
        if (h_width == 224) {
            ap_uint<224> w224;
        LOOP_SHA256_EMIT_H224:
            for (short i = 0; i < 7; ++i) {
#pragma HLS UNROLL
                uint32_t l = H[i];
                uint8_t t0 = (l >> 24) & 0xff;
                uint8_t t1 = (l >> 16) & 0xff;
                uint8_t t2 = (l >> 8) & 0xff;
                uint8_t t3 = l & 0xff;
                w224.range(32 * i + 31, 32 * i) = ((uint32_t)t0) | ((uint32_t)t1 << 8) | ((uint32_t)t2 << 16) | ((uint32_t)t3 << 24);
            }
            hash_strm.write(w224);
        } else {
            ap_uint<256> w256;
        LOOP_SHA256_EMIT_H256:
            for (short i = 0; i < 8; ++i) {
#pragma HLS UNROLL
                uint32_t l = H[i];
                uint8_t t0 = (l >> 24) & 0xff;
                uint8_t t1 = (l >> 16) & 0xff;
                uint8_t t2 = (l >> 8) & 0xff;
                uint8_t t3 = l & 0xff;
                w256.range(32 * i + 31, 32 * i) = ((uint32_t)t0) | ((uint32_t)t1 << 8) | ((uint32_t)t2 << 16) | ((uint32_t)t3 << 24);
            }
            hash_strm.write(w256);
        }
        end_hash_strm.write(false);
    }
    end_hash_strm.write(true);

} // sha256Digest_merged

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

    // Stage 1: Preprocessing
    hls::stream<SHA256Block> blk_strm("blk_strm");
#pragma HLS STREAM variable = blk_strm depth = 128
#pragma HLS RESOURCE variable = blk_strm core = FIFO_BRAM

    hls::stream<uint64_t> nblk_strm("nblk_strm");
#pragma HLS STREAM variable = nblk_strm depth = 16

    hls::stream<bool> end_nblk_strm("end_nblk_strm");
#pragma HLS STREAM variable = end_nblk_strm depth = 16

    preProcessing(msg_strm, len_strm, end_len_strm,
                  blk_strm, nblk_strm, end_nblk_strm);

    // Stage 2: Merged Digest (combines message schedule and digest)
    sha256Digest_merged<h_width>(nblk_strm, end_nblk_strm, blk_strm,
                                 hash_strm, end_hash_strm);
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
