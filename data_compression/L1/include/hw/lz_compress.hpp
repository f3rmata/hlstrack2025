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
    
    // Dual-port dictionary for simultaneous read/write
    uintDictV_t dict[LZ_DICT_SIZE];
#pragma HLS BIND_STORAGE variable = dict type = RAM_T2P impl = BRAM
#pragma HLS ARRAY_PARTITION variable = dict cyclic factor = 16 dim = 1
#pragma HLS DEPENDENCE variable = dict inter WAR false
#pragma HLS DEPENDENCE variable = dict inter RAW false
    
    uintDictV_t resetValue = 0;
    for (int i = 0; i < MATCH_LEVEL; i++) {
#pragma HLS UNROLL
        resetValue.range((i + 1) * c_dictEleWidth - 1, i * c_dictEleWidth + MATCH_LEN * 8) = -1;
    }

dict_flush:
    for (int i = 0; i < LZ_DICT_SIZE; i += 32) {
#pragma HLS PIPELINE II = 1
#pragma HLS UNROLL FACTOR = 32
        for (int j = 0; j < 32; j++) {
#pragma HLS UNROLL
            if (i + j < LZ_DICT_SIZE) dict[i + j] = resetValue;
        }
    }

    // Double buffering for window
    uint8_t present_window[MATCH_LEN];
    uint8_t next_window[MATCH_LEN];
#pragma HLS ARRAY_PARTITION variable = present_window complete
#pragma HLS ARRAY_PARTITION variable = next_window complete
    
    // Prefetch buffers for input data
    uint8_t prefetch_buf[4];
#pragma HLS ARRAY_PARTITION variable = prefetch_buf complete
    
    // Pipeline registers for hash computation
    uint32_t hash_stage1[2];
    uint32_t hash_stage2;
#pragma HLS ARRAY_PARTITION variable = hash_stage1 complete
    
    // Tree-structured comparator arrays
    uint8_t match_lens_stage1[MATCH_LEVEL];
    uint32_t match_offsets_stage1[MATCH_LEVEL];
    uint8_t match_lens_stage2[MATCH_LEVEL/2 + MATCH_LEVEL%2];
    uint32_t match_offsets_stage2[MATCH_LEVEL/2 + MATCH_LEVEL%2];
#pragma HLS ARRAY_PARTITION variable = match_lens_stage1 complete
#pragma HLS ARRAY_PARTITION variable = match_offsets_stage1 complete
#pragma HLS ARRAY_PARTITION variable = match_lens_stage2 complete
#pragma HLS ARRAY_PARTITION variable = match_offsets_stage2 complete
    
    // Prefetch initial data
    for (uint8_t i = 0; i < MATCH_LEN; i++) {
#pragma HLS UNROLL
        present_window[i] = (i < MATCH_LEN - 1) ? (uint8_t)inStream.read() : (uint8_t)0;
    }
    
    // Prefetch next 4 bytes
    for (int i = 0; i < 4; i++) {
#pragma HLS UNROLL
        prefetch_buf[i] = inStream.read();
    }
    
    uint8_t prefetch_idx = 0;
    
lz_compress:
    for (uint32_t i = MATCH_LEN - 1; i < input_size - LEFT_BYTES; i++) {
#pragma HLS PIPELINE II = 1
#pragma HLS dependence variable = dict inter false
        
        uint32_t currIdx = i - MATCH_LEN + 1;
        
        // Prefetch next input byte
        uint8_t new_byte = prefetch_buf[prefetch_idx];
        if (i + 4 < input_size - LEFT_BYTES) {
            prefetch_buf[prefetch_idx] = inStream.read();
        }
        prefetch_idx = (prefetch_idx + 1) & 0x3;
        
        // Window shift with explicit registers
        for (int m = 0; m < MATCH_LEN - 1; m++) {
#pragma HLS UNROLL
            present_window[m] = present_window[m + 1];
            next_window[m] = (m < MATCH_LEN - 2) ? present_window[m + 2] : new_byte;
        }
        present_window[MATCH_LEN - 1] = new_byte;
        next_window[MATCH_LEN - 1] = prefetch_buf[prefetch_idx];

        // Stage 1: Parallel hash computation for current and next position
        if (MIN_MATCH == 3) {
            hash_stage1[0] = ((ap_uint<12>)((present_window[0] << 4) ^ (present_window[1] << 3))) ^
                            ((ap_uint<12>)((present_window[2] << 2) ^ (present_window[0] << 1) ^ present_window[1]));
            hash_stage1[1] = ((ap_uint<12>)((present_window[1] << 4) ^ (present_window[2] << 3))) ^
                            ((ap_uint<12>)((new_byte << 2) ^ (present_window[1] << 1) ^ present_window[2]));
        } else {
            hash_stage1[0] = ((ap_uint<12>)((present_window[0] << 4) ^ (present_window[1] << 3))) ^
                            ((ap_uint<12>)((present_window[2] << 2) ^ present_window[3]));
            hash_stage1[1] = ((ap_uint<12>)((present_window[1] << 4) ^ (present_window[2] << 3))) ^
                            ((ap_uint<12>)((present_window[3] << 2) ^ new_byte));
        }
        
        uint32_t hash = hash_stage1[0];

        // Speculative dictionary lookup for next iteration
        uintDictV_t dictReadValue = dict[hash];
        uintDictV_t dictReadValue_next = dict[hash_stage1[1]];
        
        // Dictionary update
        uintDictV_t dictWriteValue = dictReadValue << c_dictEleWidth;
        for (int m = 0; m < MATCH_LEN; m++) {
#pragma HLS UNROLL
            dictWriteValue.range((m + 1) * 8 - 1, m * 8) = present_window[m];
        }
        dictWriteValue.range(c_dictEleWidth - 1, MATCH_LEN * 8) = currIdx;
        dict[hash] = dictWriteValue;

        // Fully parallel match search with SIMD-like comparison
        for (int l = 0; l < MATCH_LEVEL; l++) {
#pragma HLS UNROLL
            uintDict_t compareWith = dictReadValue.range((l + 1) * c_dictEleWidth - 1, l * c_dictEleWidth);
            uint32_t compareIdx = compareWith.range(c_dictEleWidth - 1, MATCH_LEN * 8);
            
            // Vectorized comparison
            ap_uint<MATCH_LEN> match_bits;
#pragma HLS ARRAY_PARTITION variable = match_bits complete
            
            // Unroll match comparison completely
            for (int m = 0; m < MATCH_LEN; m++) {
#pragma HLS UNROLL
                if (MATCH_LEN == 6 && m < 6) {
                    match_bits[m] = (present_window[m] == compareWith.range((m + 1) * 8 - 1, m * 8));
                } else if (MATCH_LEN == 4 && m < 4) {
                    match_bits[m] = (present_window[m] == compareWith.range((m + 1) * 8 - 1, m * 8));
                }
            }
            
            // Binary tree reduction for length counting - fixed type casting
            // Optimized priority-encoder structure for length counting
            uint8_t len = 0;
            if (MATCH_LEN == 6) {
                if (match_bits[0] == 0) len = 0;
                else if (match_bits[1] == 0) len = 1;
                else if (match_bits[2] == 0) len = 2;
                else if (match_bits[3] == 0) len = 3;
                else if (match_bits[4] == 0) len = 4;
                else if (match_bits[5] == 0) len = 5;
                else len = 6;
            } else { // Assuming MATCH_LEN == 4
                if (match_bits[0] == 0) len = 0;
                else if (match_bits[1] == 0) len = 1;
                else if (match_bits[2] == 0) len = 2;
                else if (match_bits[3] == 0) len = 3;
                else len = 4;
            }
            
            // Parallel validity check
            uint32_t offset_val = currIdx - compareIdx - 1;
            ap_uint<1> v1 = (currIdx > compareIdx) && (compareIdx != 0xFFFFFF);
            ap_uint<1> v2 = (offset_val < LZ_MAX_OFFSET_LIMIT);
            ap_uint<1> v3 = (offset_val >= MIN_OFFSET);
            ap_uint<1> v4 = !((len == 3) && (offset_val > 4096));
            ap_uint<1> v5 = (len >= MIN_MATCH);
            bool valid = v1 & v2 & v3 & v4 & v5;
            
            match_lens_stage1[l] = valid ? len : (uint8_t)0;
            match_offsets_stage1[l] = valid ? offset_val : (uint32_t)0;
        }
        
        // Two-level tree reduction for best match
        for (int l = 0; l < MATCH_LEVEL; l += 2) {
#pragma HLS UNROLL
            bool select_next = (l + 1 < MATCH_LEVEL) && (match_lens_stage1[l+1] > match_lens_stage1[l]);
            match_lens_stage2[l/2] = select_next ? match_lens_stage1[l+1] : match_lens_stage1[l];
            match_offsets_stage2[l/2] = select_next ? match_offsets_stage1[l+1] : match_offsets_stage1[l];
        }
        
        // Final reduction
        uint8_t best_len = match_lens_stage2[0];
        uint32_t best_offset = match_offsets_stage2[0];
        for (int l = 1; l < (MATCH_LEVEL/2 + MATCH_LEVEL%2); l++) {
#pragma HLS UNROLL
            bool select_this = (match_lens_stage2[l] > best_len);
            best_len = select_this ? match_lens_stage2[l] : best_len;
            best_offset = select_this ? match_offsets_stage2[l] : best_offset;
        }
        
        // Pack and output
        ap_uint<32> outValue;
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
    
#ifndef AVOID_STATIC_MODE
    static bool resetDictFlag = true;
    static uint32_t relativeNumBlocks = 0;
#else
    bool resetDictFlag = true;
    uint32_t relativeNumBlocks = 0;
#endif

    uintDictV_t dict[LZ_DICT_SIZE];
#pragma HLS BIND_STORAGE variable = dict type = RAM_T2P impl = BRAM
#pragma HLS ARRAY_PARTITION variable = dict cyclic factor = 2 dim = 1

    uint8_t present_window[MATCH_LEN];
#pragma HLS ARRAY_PARTITION variable = present_window complete
    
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
        dict_flush:
            for (int i = 0; i < LZ_DICT_SIZE; i++) {
#pragma HLS PIPELINE II = 1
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
        
    lz_fill_present_win:
        while (iIdx < MATCH_LEN - 1) {
#pragma HLS PIPELINE II = 1
            inVal = nextVal;
            nextVal = inStream.read();
            present_window[++iIdx] = inVal.data[0];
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
            
            uint8_t inValue = lclBufStream.read();
            lclBufStream << nextVal.data[0];
            nextVal = inStream.read();

            for (uint8_t m = 0; m < MATCH_LEN - 1; m++) {
#pragma HLS UNROLL
                present_window[m] = present_window[m + 1];
            }
            present_window[MATCH_LEN - 1] = inValue;

            uint32_t hash = ((uint32_t)present_window[0] << 4) ^ 
                           ((uint32_t)present_window[1] << 2) ^ 
                           (uint32_t)present_window[2];

            uintDictV_t dictReadValue = dict[hash];
            
            uintDictV_t dictWriteValue = dictReadValue << c_dictEleWidth;
            for (int m = 0; m < MATCH_LEN; m++) {
#pragma HLS UNROLL
                dictWriteValue.range((m + 1) * 8 - 1, m * 8) = present_window[m];
            }
            dictWriteValue.range(c_dictEleWidth - 1, MATCH_LEN * 8) = currIdx;
            dict[hash] = dictWriteValue;

            uint32_t block_start = relativeNumBlocks * MAX_INPUT_SIZE;
            
            uint8_t best_len = 0;
            uint32_t best_offset = 0;
            
            for (int l = 0; l < MATCH_LEVEL; l++) {
#pragma HLS UNROLL
                uintDict_t compareWith = dictReadValue.range((l + 1) * c_dictEleWidth - 1, l * c_dictEleWidth);
                uint32_t compareIdx = compareWith.range(c_dictEleWidth - 1, MATCH_LEN * 8);
                
                uint8_t len = 0;
                for (uint8_t m = 0; m < MATCH_LEN; m++) {
#pragma HLS UNROLL
                    if (present_window[m] == compareWith.range((m + 1) * 8 - 1, m * 8)) {
                        len++;
                    } else {
                        break;
                    }
                }
                
                uint32_t offset_val = currIdx - compareIdx - 1;
                bool valid = (len >= MIN_MATCH) && 
                            (compareIdx >= block_start) && 
                            (compareIdx < currIdx) &&
                            (offset_val < LZ_MAX_OFFSET_LIMIT);
                
                if (valid && (len > best_len)) {
                    best_len = len;
                    best_offset = offset_val;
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
