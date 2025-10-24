## HLS Synthesis Report Analysis

You are analyzing a Vitis HLS synthesis report for SHA-256.

### Evaluation Metrics:
- T_exec = Estimated_Clock_Period × Cosim_Latency
- Goal: Minimize T_exec while meeting timing (Slack ≥ 0)

### Resource Constraints:
- LUT < 53,200
- DSP < 220
- BRAM < 280

### Synthesis Report:
```


================================================================
== Synthesis Summary Report of 'test_hmac_sha256'
================================================================
+ General Information: 
    * Date:           Thu Oct 23 20:09:27 2025
    * Version:        2024.2 (Build 5238294 on Nov  8 2024)
    * Project:        hls
    * Solution:       hls (Vivado IP Flow Target)
    * Product family: zynq
    * Target device:  xc7z020-clg484-1
    

+ Performance & Resource Estimates: 
    
    PS: '+' for module; 'o' for loop; '*' for dataflow
    +-----------------------------------------------------------------------------------------+--------+-------+---------+-----------+----------+---------+------+----------+------+----+-------------+-------------+-----+
    |                                         Modules                                         |  Issue |       | Latency |  Latency  | Iteration|         | Trip |          |      |    |             |             |     |
    |                                         & Loops                                         |  Type  | Slack | (cycles)|    (ns)   |  Latency | Interval| Count| Pipelined| BRAM | DSP|      FF     |     LUT     | URAM|
    +-----------------------------------------------------------------------------------------+--------+-------+---------+-----------+----------+---------+------+----------+------+----+-------------+-------------+-----+
    |+ test_hmac_sha256                                                                       |  Timing|  -3.86|        -|          -|         -|        -|     -|        no|     -|   -|  16933 (15%)|  15428 (29%)|    -|
    | + hmacDataflow_32_64_256_32_64_sha256_wrapper_s*                                        |  Timing|  -3.86|        -|          -|         -|        -|     -|  dataflow|     -|   -|  16928 (15%)|  15412 (28%)|    -|
    |  + kpad_32_64_256_32_64_sha256_wrapper_s                                                |       -|   6.39|        -|          -|         -|        -|     -|        no|     -|   -|    271 (~0%)|    1197 (2%)|    -|
    |   o VITIS_LOOP_125_1                                                                    |       -|  13.50|        -|          -|        14|        -|     -|        no|     -|   -|            -|            -|    -|
    |    + kpad_32_64_256_32_64_sha256_wrapper_Pipeline_VITIS_LOOP_127_2                      |       -|   8.43|       10|    150.000|         -|       10|     -|        no|     -|   -|    263 (~0%)|     84 (~0%)|    -|
    |     o VITIS_LOOP_127_2                                                                  |       -|  13.50|        8|    120.000|         2|        1|     8|       yes|     -|   -|            -|            -|    -|
    |  + msgHash_32_64_256_32_64_sha256_wrapper_s*                                            |  Timing|  -3.86|        -|          -|         -|        -|     -|  dataflow|     -|   -|    7838 (7%)|   7111 (13%)|    -|
    |   + mergeKipad_32_64_256_64_s                                                           |       -|   2.87|        -|          -|         -|        -|     -|        no|     -|   -|    1173 (1%)|     597 (1%)|    -|
    |    o VITIS_LOOP_159_1                                                                   |       -|  13.50|        -|          -|         -|        -|     -|        no|     -|   -|            -|            -|    -|
    |     + mergeKipad_32_64_256_64_Pipeline_VITIS_LOOP_169_2                                 |       -|   8.54|       18|    270.000|         -|       18|     -|        no|     -|   -|    520 (~0%)|     85 (~0%)|    -|
    |      o VITIS_LOOP_169_2                                                                 |       -|  13.50|       16|    240.000|         2|        1|    16|       yes|     -|   -|            -|            -|    -|
    |     + mergeKipad_32_64_256_64_Pipeline_VITIS_LOOP_178_3                                 |       -|   6.07|        -|          -|         -|        -|     -|        no|     -|   -|     67 (~0%)|    200 (~0%)|    -|
    |      o VITIS_LOOP_178_3                                                                 |       -|  13.50|        -|          -|         2|        1|     -|       yes|     -|   -|            -|            -|    -|
    |   + hash                                                                                |  Timing|  -3.86|        -|          -|         -|        -|     -|        no|     -|   -|    6367 (5%)|   6178 (11%)|    -|
    |    + sha256_top_32_256_s*                                                               |  Timing|  -3.86|        -|          -|         -|        -|     -|  dataflow|     -|   -|    6361 (5%)|   6151 (11%)|    -|
    |     + preProcessing                                                                     |       -|   0.95|        -|          -|         -|        -|     -|        no|     -|   -|    1722 (1%)|    1429 (2%)|    -|
    |      o LOOP_SHA256_GENENERATE_MAIN                                                      |       -|  13.50|        -|          -|        41|        -|     -|        no|     -|   -|            -|            -|    -|
    |       + preProcessing_Pipeline_LOOP_SHA256_GEN_FULL_BLKS                                |       -|   5.82|       18|    270.000|         -|       18|     -|        no|     -|   -|    559 (~0%)|    312 (~0%)|    -|
    |        o LOOP_SHA256_GEN_FULL_BLKS                                                      |       -|  13.50|       16|    240.000|        17|       16|     1|       yes|     -|   -|            -|            -|    -|
    |       + preProcessing_Pipeline_LOOP_SHA256_GEN_COPY_TAIL_AND_ONE                        |       -|   7.48|       16|    240.000|         -|       16|     -|        no|     -|   -|    454 (~0%)|     579 (1%)|    -|
    |        o LOOP_SHA256_GEN_COPY_TAIL_AND_ONE                                              |       -|  13.50|       14|    210.000|         2|        1|    14|       yes|     -|   -|            -|            -|    -|
    |     + dup_strm                                                                          |       -|   6.05|        6|     90.000|         -|        6|     -|        no|     -|   -|     16 (~0%)|    253 (~0%)|    -|
    |      + dup_strm_Pipeline_VITIS_LOOP_513_1                                               |       -|   6.05|        3|     45.000|         -|        3|     -|        no|     -|   -|      8 (~0%)|    119 (~0%)|    -|
    |       o VITIS_LOOP_513_1                                                                |       -|  13.50|        1|     15.000|         2|        1|     1|       yes|     -|   -|            -|            -|    -|
    |     + generateMsgSchedule                                                               |       -|   1.81|        -|          -|         -|        -|     -|        no|     -|   -|    2781 (2%)|    1544 (2%)|    -|
    |      o VITIS_LOOP_535_1                                                                 |       -|  13.50|        -|          -|        75|        -|     -|        no|     -|   -|            -|            -|    -|
    |       o VITIS_LOOP_537_2                                                                |       -|  13.50|       73|  1.095e+03|        73|        -|     1|        no|     -|   -|            -|            -|    -|
    |        + generateMsgSchedule_Pipeline_LOOP_SHA256_PREPARE_WT16                          |       -|   8.54|       18|    270.000|         -|       18|     -|        no|     -|   -|    552 (~0%)|    141 (~0%)|    -|
    |         o LOOP_SHA256_PREPARE_WT16                                                      |       -|  13.50|       16|    240.000|         2|        1|    16|       yes|     -|   -|            -|            -|    -|
    |        + generateMsgSchedule_Pipeline_LOOP_SHA256_PREPARE_WT64                          |       -|   1.81|       50|    750.000|         -|       50|     -|        no|     -|   -|    1514 (1%)|    1145 (2%)|    -|
    |         o LOOP_SHA256_PREPARE_WT64                                                      |       -|  13.50|       48|    720.000|         2|        1|    48|       yes|     -|   -|            -|            -|    -|
    |     + sha256Digest_256_s                                                                |  Timing|  -3.86|       71|  1.232e+03|         -|       71|     -|        no|     -|   -|   1050 (~0%)|    2241 (4%)|    -|
    |      o LOOP_SHA256_DIGEST_MAIN                                                          |       -|  13.50|       70|  1.215e+03|        70|        -|     1|        no|     -|   -|            -|            -|    -|
    |       + sha256Digest_256_Pipeline_LOOP_SHA256_DIGEST_NBLK_LOOP_SHA256_UPDATE_64_ROUNDS  |  Timing|  -3.86|       66|  1.145e+03|         -|       66|     -|        no|     -|   -|    914 (~0%)|    2145 (4%)|    -|
    |        o LOOP_SHA256_DIGEST_NBLK_LOOP_SHA256_UPDATE_64_ROUNDS                           |       -|  13.50|       64|  1.111e+03|         2|        1|    64|       yes|     -|   -|            -|            -|    -|
    |  + resHash_32_64_256_32_64_sha256_wrapper_s*                                            |  Timing|  -3.86|        -|          -|         -|        -|     -|  dataflow|     -|   -|    8225 (7%)|   6694 (12%)|    -|
    |   + mergeKopad_32_64_256_32_64_s                                                        |       -|   6.23|        -|          -|         -|        -|     -|        no|     -|   -|    1561 (1%)|    310 (~0%)|    -|
    |    o VITIS_LOOP_225_1                                                                   |       -|  13.50|        -|          -|        33|        -|     -|        no|     -|   -|            -|            -|    -|
    |     + mergeKopad_32_64_256_32_64_Pipeline_VITIS_LOOP_232_2                              |       -|   8.54|       18|    270.000|         -|       18|     -|        no|     -|   -|    520 (~0%)|     85 (~0%)|    -|
    |      o VITIS_LOOP_232_2                                                                 |       -|  13.50|       16|    240.000|         2|        1|    16|       yes|     -|   -|            -|            -|    -|
    |     + mergeKopad_32_64_256_32_64_Pipeline_VITIS_LOOP_238_3                              |       -|   8.59|       10|    150.000|         -|       10|     -|        no|     -|   -|    263 (~0%)|     84 (~0%)|    -|
    |      o VITIS_LOOP_238_3                                                                 |       -|  13.50|        8|    120.000|         2|        1|     8|       yes|     -|   -|            -|            -|    -|
    |   + hash_1                                                                              |  Timing|  -3.86|        -|          -|         -|        -|     -|        no|     -|   -|    6367 (5%)|   6178 (11%)|    -|
    |    + sha256_top_32_256_s*                                                               |  Timing|  -3.86|        -|          -|         -|        -|     -|  dataflow|     -|   -|    6361 (5%)|   6151 (11%)|    -|
    |     + preProcessing                                                                     |       -|   0.95|        -|          -|         -|        -|     -|        no|     -|   -|    1722 (1%)|    1429 (2%)|    -|
    |      o LOOP_SHA256_GENENERATE_MAIN                                                      |       -|  13.50|        -|          -|        41|        -|     -|        no|     -|   -|            -|            -|    -|
    |       + preProcessing_Pipeline_LOOP_SHA256_GEN_FULL_BLKS                                |       -|   5.82|       18|    270.000|         -|       18|     -|        no|     -|   -|    559 (~0%)|    312 (~0%)|    -|
    |        o LOOP_SHA256_GEN_FULL_BLKS                                                      |       -|  13.50|       16|    240.000|        17|       16|     1|       yes|     -|   -|            -|            -|    -|
    |       + preProcessing_Pipeline_LOOP_SHA256_GEN_COPY_TAIL_AND_ONE                        |       -|   7.48|       16|    240.000|         -|       16|     -|        no|     -|   -|    454 (~0%)|     579 (1%)|    -|
    |        o LOOP_SHA256_GEN_COPY_TAIL_AND_ONE                                              |       -|  13.50|       14|    210.000|         2|        1|    14|       yes|     -|   -|            -|            -|    -|
    |     + dup_strm                                                                          |       -|   6.05|        6|     90.000|         -|        6|     -|        no|     -|   -|     16 (~0%)|    253 (~0%)|    -|
    |      + dup_strm_Pipeline_VITIS_LOOP_513_1                                               |       -|   6.05|        3|     45.000|         -|        3|     -|        no|     -|   -|      8 (~0%)|    119 (~0%)|    -|
    |       o VITIS_LOOP_513_1                                                                |       -|  13.50|        1|     15.000|         2|        1|     1|       yes|     -|   -|            -|            -|    -|
    |     + generateMsgSchedule                                                               |       -|   1.81|        -|          -|         -|        -|     -|        no|     -|   -|    2781 (2%)|    1544 (2%)|    -|
    |      o VITIS_LOOP_535_1                                                                 |       -|  13.50|        -|          -|        75|        -|     -|        no|     -|   -|            -|            -|    -|
    |       o VITIS_LOOP_537_2                                                                |       -|  13.50|       73|  1.095e+03|        73|        -|     1|        no|     -|   -|            -|            -|    -|
    |        + generateMsgSchedule_Pipeline_LOOP_SHA256_PREPARE_WT16                          |       -|   8.54|       18|    270.000|         -|       18|     -|        no|     -|   -|    552 (~0%)|    141 (~0%)|    -|
    |         o LOOP_SHA256_PREPARE_WT16                                                      |       -|  13.50|       16|    240.000|         2|        1|    16|       yes|     -|   -|            -|            -|    -|
    |        + generateMsgSchedule_Pipeline_LOOP_SHA256_PREPARE_WT64                          |       -|   1.81|       50|    750.000|         -|       50|     -|        no|     -|   -|    1514 (1%)|    1145 (2%)|    -|
    |         o LOOP_SHA256_PREPARE_WT64                                                      |       -|  13.50|       48|    720.000|         2|        1|    48|       yes|     -|   -|            -|            -|    -|
    |     + sha256Digest_256_s                                                                |  Timing|  -3.86|       71|  1.232e+03|         -|       71|     -|        no|     -|   -|   1050 (~0%)|    2241 (4%)|    -|
    |      o LOOP_SHA256_DIGEST_MAIN                                                          |       -|  13.50|       70|  1.215e+03|        70|        -|     1|        no|     -|   -|            -|            -|    -|
    |       + sha256Digest_256_Pipeline_LOOP_SHA256_DIGEST_NBLK_LOOP_SHA256_UPDATE_64_ROUNDS  |  Timing|  -3.86|       66|  1.145e+03|         -|       66|     -|        no|     -|   -|    914 (~0%)|    2145 (4%)|    -|
    |        o LOOP_SHA256_DIGEST_NBLK_LOOP_SHA256_UPDATE_64_ROUNDS                           |       -|  13.50|       64|  1.111e+03|         2|        1|    64|       yes|     -|   -|            -|            -|    -|
    +-----------------------------------------------------------------------------------------+--------+-------+---------+-----------+----------+---------+------+----------+------+----+-------------+-------------+-----+


================================================================
== HW Interfaces
================================================================
* AP_FIFO
+-----------+-----------+------------+
| Interface | Direction | Data Width |
+-----------+-----------+------------+
| eHshStrm  | out       | 1          |
| eLenStrm  | in        | 1          |
| hshStrm   | out       | 256        |
| keyStrm   | in        | 32         |
| lenStrm   | in        | 64         |
| msgStrm   | in        | 32         |
+-----------+-----------+------------+

* TOP LEVEL CONTROL
+-----------+------------+-----------------------------------+
| Interface | Type       | Ports                             |
+-----------+------------+-----------------------------------+
| ap_clk    | clock      | ap_clk                            |
| ap_rst    | reset      | ap_rst                            |
| ap_ctrl   | ap_ctrl_hs | ap_done ap_idle ap_ready ap_start |
+-----------+------------+-----------------------------------+


================================================================
== SW I/O Information
================================================================
* Top Function Arguments
+----------+-----------+--------------------------+
| Argument | Direction | Datatype                 |
+----------+-----------+--------------------------+
| keyStrm  | in        | stream<ap_uint<32>, 0>&  |
| msgStrm  | in        | stream<ap_uint<32>, 0>&  |
| lenStrm  | in        | stream<ap_uint<64>, 0>&  |
| eLenStrm | in        | stream<bool, 0>&         |
| hshStrm  | out       | stream<ap_uint<256>, 0>& |
| eHshStrm | out       | stream<bool, 0>&         |
+----------+-----------+--------------------------+

* SW-to-HW Mapping
+----------+--------------+-----------+
| Argument | HW Interface | HW Type   |
+----------+--------------+-----------+
| keyStrm  | keyStrm      | interface |
| msgStrm  | msgStrm      | interface |
| lenStrm  | lenStrm      | interface |
| eLenStrm | eLenStrm     | interface |
| hshStrm  | hshStrm      | interface |
| eHshStrm | eHshStrm     | interface |
+----------+--------------+-----------+


================================================================
== M_AXI Burst Information
================================================================
 Note: All burst requests might be further partitioned into multiple requests during RTL generation based on max_read_burst_length or max_write_burst_length settings.


================================================================
== Bind Op Report
================================================================
+------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+-----+--------+-----------------+-----------+--------------------------+---------+
| Name                                                                                                                                                                               | DSP | Pragma | Variable        | Op        | Impl                     | Latency |
+------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+-----+--------+-----------------+-----------+--------------------------+---------+
| + test_hmac_sha256                                                                                                                                                                 | 0   |        |                 |           |                          |         |
|  + hmacDataflow_32_64_256_32_64_sha256_wrapper_s                                                                                                                                   | 0   |        |                 |           |                          |         |
|   + kpad_32_64_256_32_64_sha256_wrapper_s                                                                                                                                          | 0   |        |                 |           |                          |         |
|     xor_ln138_fu_257_p2                                                                                                                                                            |     |        | xor_ln138       | xor       | auto                     | 0       |
|     xor_ln139_fu_263_p2                                                                                                                                                            |     |        | xor_ln139       | xor       | auto                     | 0       |
|     xor_ln138_1_fu_277_p2                                                                                                                                                          |     |        | xor_ln138_1     | xor       | auto                     | 0       |
|     xor_ln139_1_fu_283_p2                                                                                                                                                          |     |        | xor_ln139_1     | xor       | auto                     | 0       |
|     xor_ln138_2_fu_297_p2                                                                                                                                                          |     |        | xor_ln138_2     | xor       | auto                     | 0       |
|     xor_ln139_2_fu_303_p2                                                                                                                                                          |     |        | xor_ln139_2     | xor       | auto                     | 0       |
|     xor_ln138_3_fu_317_p2                                                                                                                                                          |     |        | xor_ln138_3     | xor       | auto                     | 0       |
|     xor_ln139_3_fu_323_p2                                                                                                                                                          |     |        | xor_ln139_3     | xor       | auto                     | 0       |
|     xor_ln138_4_fu_337_p2                                                                                                                                                          |     |        | xor_ln138_4     | xor       | auto                     | 0       |
|     xor_ln139_4_fu_343_p2                                                                                                                                                          |     |        | xor_ln139_4     | xor       | auto                     | 0       |
|     xor_ln138_5_fu_357_p2                                                                                                                                                          |     |        | xor_ln138_5     | xor       | auto                     | 0       |
|     xor_ln139_5_fu_363_p2                                                                                                                                                          |     |        | xor_ln139_5     | xor       | auto                     | 0       |
|     xor_ln138_6_fu_377_p2                                                                                                                                                          |     |        | xor_ln138_6     | xor       | auto                     | 0       |
|     xor_ln139_6_fu_383_p2                                                                                                                                                          |     |        | xor_ln139_6     | xor       | auto                     | 0       |
|     xor_ln138_7_fu_397_p2                                                                                                                                                          |     |        | xor_ln138_7     | xor       | auto                     | 0       |
|     xor_ln139_7_fu_403_p2                                                                                                                                                          |     |        | xor_ln139_7     | xor       | auto                     | 0       |
|     xor_ln138_8_fu_417_p2                                                                                                                                                          |     |        | xor_ln138_8     | xor       | auto                     | 0       |
|     xor_ln139_8_fu_423_p2                                                                                                                                                          |     |        | xor_ln139_8     | xor       | auto                     | 0       |
|     xor_ln138_9_fu_437_p2                                                                                                                                                          |     |        | xor_ln138_9     | xor       | auto                     | 0       |
|     xor_ln139_9_fu_443_p2                                                                                                                                                          |     |        | xor_ln139_9     | xor       | auto                     | 0       |
|     xor_ln138_10_fu_457_p2                                                                                                                                                         |     |        | xor_ln138_10    | xor       | auto                     | 0       |
|     xor_ln139_10_fu_463_p2                                                                                                                                                         |     |        | xor_ln139_10    | xor       | auto                     | 0       |
|     xor_ln138_11_fu_477_p2                                                                                                                                                         |     |        | xor_ln138_11    | xor       | auto                     | 0       |
|     xor_ln139_11_fu_483_p2                                                                                                                                                         |     |        | xor_ln139_11    | xor       | auto                     | 0       |
|     xor_ln138_12_fu_497_p2                                                                                                                                                         |     |        | xor_ln138_12    | xor       | auto                     | 0       |
|     xor_ln139_12_fu_503_p2                                                                                                                                                         |     |        | xor_ln139_12    | xor       | auto                     | 0       |
|     xor_ln138_13_fu_517_p2                                                                                                                                                         |     |        | xor_ln138_13    | xor       | auto                     | 0       |
|     xor_ln139_13_fu_523_p2                                                                                                                                                         |     |        | xor_ln139_13    | xor       | auto                     | 0       |
|     xor_ln138_14_fu_537_p2                                                                                                                                                         |     |        | xor_ln138_14    | xor       | auto                     | 0       |
|     xor_ln139_14_fu_543_p2                                                                                                                                                         |     |        | xor_ln139_14    | xor       | auto                     | 0       |
|     xor_ln138_15_fu_557_p2                                                                                                                                                         |     |        | xor_ln138_15    | xor       | auto                     | 0       |
|     xor_ln139_15_fu_563_p2                                                                                                                                                         |     |        | xor_ln139_15    | xor       | auto                     | 0       |
|     xor_ln138_16_fu_577_p2                                                                                                                                                         |     |        | xor_ln138_16    | xor       | auto                     | 0       |
|     xor_ln139_16_fu_583_p2                                                                                                                                                         |     |        | xor_ln139_16    | xor       | auto                     | 0       |
|     xor_ln138_17_fu_597_p2                                                                                                                                                         |     |        | xor_ln138_17    | xor       | auto                     | 0       |
|     xor_ln139_17_fu_603_p2                                                                                                                                                         |     |        | xor_ln139_17    | xor       | auto                     | 0       |
|     xor_ln138_18_fu_617_p2                                                                                                                                                         |     |        | xor_ln138_18    | xor       | auto                     | 0       |
|     xor_ln139_18_fu_623_p2                                                                                                                                                         |     |        | xor_ln139_18    | xor       | auto                     | 0       |
|     xor_ln138_19_fu_637_p2                                                                                                                                                         |     |        | xor_ln138_19    | xor       | auto                     | 0       |
|     xor_ln139_19_fu_643_p2                                                                                                                                                         |     |        | xor_ln139_19    | xor       | auto                     | 0       |
|     xor_ln138_20_fu_657_p2                                                                                                                                                         |     |        | xor_ln138_20    | xor       | auto                     | 0       |
|     xor_ln139_20_fu_663_p2                                                                                                                                                         |     |        | xor_ln139_20    | xor       | auto                     | 0       |
|     xor_ln138_21_fu_677_p2                                                                                                                                                         |     |        | xor_ln138_21    | xor       | auto                     | 0       |
|     xor_ln139_21_fu_683_p2                                                                                                                                                         |     |        | xor_ln139_21    | xor       | auto                     | 0       |
|     xor_ln138_22_fu_697_p2                                                                                                                                                         |     |        | xor_ln138_22    | xor       | auto                     | 0       |
|     xor_ln139_22_fu_703_p2                                                                                                                                                         |     |        | xor_ln139_22    | xor       | auto                     | 0       |
|     xor_ln138_23_fu_717_p2                                                                                                                                                         |     |        | xor_ln138_23    | xor       | auto                     | 0       |
|     xor_ln139_23_fu_723_p2                                                                                                                                                         |     |        | xor_ln139_23    | xor       | auto                     | 0       |
|     xor_ln138_24_fu_737_p2                                                                                                                                                         |     |        | xor_ln138_24    | xor       | auto                     | 0       |
|     xor_ln139_24_fu_743_p2                                                                                                                                                         |     |        | xor_ln139_24    | xor       | auto                     | 0       |
|     xor_ln138_25_fu_757_p2                                                                                                                                                         |     |        | xor_ln138_25    | xor       | auto                     | 0       |
|     xor_ln139_25_fu_763_p2                                                                                                                                                         |     |        | xor_ln139_25    | xor       | auto                     | 0       |
|     xor_ln138_26_fu_777_p2                                                                                                                                                         |     |        | xor_ln138_26    | xor       | auto                     | 0       |
|     xor_ln139_26_fu_783_p2                                                                                                                                                         |     |        | xor_ln139_26    | xor       | auto                     | 0       |
|     xor_ln138_27_fu_797_p2                                                                                                                                                         |     |        | xor_ln138_27    | xor       | auto                     | 0       |
|     xor_ln139_27_fu_803_p2                                                                                                                                                         |     |        | xor_ln139_27    | xor       | auto                     | 0       |
|     xor_ln138_28_fu_817_p2                                                                                                                                                         |     |        | xor_ln138_28    | xor       | auto                     | 0       |
|     xor_ln139_28_fu_823_p2                                                                                                                                                         |     |        | xor_ln139_28    | xor       | auto                     | 0       |
|     xor_ln138_29_fu_837_p2                                                                                                                                                         |     |        | xor_ln138_29    | xor       | auto                     | 0       |
|     xor_ln139_29_fu_843_p2                                                                                                                                                         |     |        | xor_ln139_29    | xor       | auto                     | 0       |
|     xor_ln138_30_fu_857_p2                                                                                                                                                         |     |        | xor_ln138_30    | xor       | auto                     | 0       |
|     xor_ln139_30_fu_863_p2                                                                                                                                                         |     |        | xor_ln139_30    | xor       | auto                     | 0       |
|     xor_ln138_31_fu_877_p2                                                                                                                                                         |     |        | xor_ln138_31    | xor       | auto                     | 0       |
|     xor_ln139_31_fu_883_p2                                                                                                                                                         |     |        | xor_ln139_31    | xor       | auto                     | 0       |
|     xor_ln138_32_fu_897_p2                                                                                                                                                         |     |        | xor_ln138_32    | xor       | auto                     | 0       |
|     xor_ln139_32_fu_903_p2                                                                                                                                                         |     |        | xor_ln139_32    | xor       | auto                     | 0       |
|     xor_ln138_33_fu_917_p2                                                                                                                                                         |     |        | xor_ln138_33    | xor       | auto                     | 0       |
|     xor_ln139_33_fu_923_p2                                                                                                                                                         |     |        | xor_ln139_33    | xor       | auto                     | 0       |
|     xor_ln138_34_fu_937_p2                                                                                                                                                         |     |        | xor_ln138_34    | xor       | auto                     | 0       |
|     xor_ln139_34_fu_943_p2                                                                                                                                                         |     |        | xor_ln139_34    | xor       | auto                     | 0       |
|     xor_ln138_35_fu_957_p2                                                                                                                                                         |     |        | xor_ln138_35    | xor       | auto                     | 0       |
|     xor_ln139_35_fu_963_p2                                                                                                                                                         |     |        | xor_ln139_35    | xor       | auto                     | 0       |
|     xor_ln138_36_fu_977_p2                                                                                                                                                         |     |        | xor_ln138_36    | xor       | auto                     | 0       |
|     xor_ln139_36_fu_983_p2                                                                                                                                                         |     |        | xor_ln139_36    | xor       | auto                     | 0       |
|     xor_ln138_37_fu_997_p2                                                                                                                                                         |     |        | xor_ln138_37    | xor       | auto                     | 0       |
|     xor_ln139_37_fu_1003_p2                                                                                                                                                        |     |        | xor_ln139_37    | xor       | auto                     | 0       |
|     xor_ln138_38_fu_1017_p2                                                                                                                                                        |     |        | xor_ln138_38    | xor       | auto                     | 0       |
|     xor_ln139_38_fu_1023_p2                                                                                                                                                        |     |        | xor_ln139_38    | xor       | auto                     | 0       |
|     xor_ln138_39_fu_1037_p2                                                                                                                                                        |     |        | xor_ln138_39    | xor       | auto                     | 0       |
|     xor_ln139_39_fu_1043_p2                                                                                                                                                        |     |        | xor_ln139_39    | xor       | auto                     | 0       |
|     xor_ln138_40_fu_1057_p2                                                                                                                                                        |     |        | xor_ln138_40    | xor       | auto                     | 0       |
|     xor_ln139_40_fu_1063_p2                                                                                                                                                        |     |        | xor_ln139_40    | xor       | auto                     | 0       |
|     xor_ln138_41_fu_1077_p2                                                                                                                                                        |     |        | xor_ln138_41    | xor       | auto                     | 0       |
|     xor_ln139_41_fu_1083_p2                                                                                                                                                        |     |        | xor_ln139_41    | xor       | auto                     | 0       |
|     xor_ln138_42_fu_1097_p2                                                                                                                                                        |     |        | xor_ln138_42    | xor       | auto                     | 0       |
|     xor_ln139_42_fu_1103_p2                                                                                                                                                        |     |        | xor_ln139_42    | xor       | auto                     | 0       |
|     xor_ln138_43_fu_1117_p2                                                                                                                                                        |     |        | xor_ln138_43    | xor       | auto                     | 0       |
|     xor_ln139_43_fu_1123_p2                                                                                                                                                        |     |        | xor_ln139_43    | xor       | auto                     | 0       |
|     xor_ln138_44_fu_1137_p2                                                                                                                                                        |     |        | xor_ln138_44    | xor       | auto                     | 0       |
|     xor_ln139_44_fu_1143_p2                                                                                                                                                        |     |        | xor_ln139_44    | xor       | auto                     | 0       |
|     xor_ln138_45_fu_1157_p2                                                                                                                                                        |     |        | xor_ln138_45    | xor       | auto                     | 0       |
|     xor_ln139_45_fu_1163_p2                                                                                                                                                        |     |        | xor_ln139_45    | xor       | auto                     | 0       |
|     xor_ln138_46_fu_1177_p2                                                                                                                                                        |     |        | xor_ln138_46    | xor       | auto                     | 0       |
|     xor_ln139_46_fu_1183_p2                                                                                                                                                        |     |        | xor_ln139_46    | xor       | auto                     | 0       |
|     xor_ln138_47_fu_1197_p2                                                                                                                                                        |     |        | xor_ln138_47    | xor       | auto                     | 0       |
|     xor_ln139_47_fu_1203_p2                                                                                                                                                        |     |        | xor_ln139_47    | xor       | auto                     | 0       |
|     xor_ln138_48_fu_1217_p2                                                                                                                                                        |     |        | xor_ln138_48    | xor       | auto                     | 0       |
|     xor_ln139_48_fu_1223_p2                                                                                                                                                        |     |        | xor_ln139_48    | xor       | auto                     | 0       |
|     xor_ln138_49_fu_1237_p2                                                                                                                                                        |     |        | xor_ln138_49    | xor       | auto                     | 0       |
|     xor_ln139_49_fu_1243_p2                                                                                                                                                        |     |        | xor_ln139_49    | xor       | auto                     | 0       |
|     xor_ln138_50_fu_1257_p2                                                                                                                                                        |     |        | xor_ln138_50    | xor       | auto                     | 0       |
|     xor_ln139_50_fu_1263_p2                                                                                                                                                        |     |        | xor_ln139_50    | xor       | auto                     | 0       |
|     xor_ln138_51_fu_1277_p2                                                                                                                                                        |     |        | xor_ln138_51    | xor       | auto                     | 0       |
|     xor_ln139_51_fu_1283_p2                                                                                                                                                        |     |        | xor_ln139_51    | xor       | auto                     | 0       |
|     xor_ln138_52_fu_1297_p2                                                                                                                                                        |     |        | xor_ln138_52    | xor       | auto                     | 0       |
|     xor_ln139_52_fu_1303_p2                                                                                                                                                        |     |        | xor_ln139_52    | xor       | auto                     | 0       |
|     xor_ln138_53_fu_1317_p2                                                                                                                                                        |     |        | xor_ln138_53    | xor       | auto                     | 0       |
|     xor_ln139_53_fu_1323_p2                                                                                                                                                        |     |        | xor_ln139_53    | xor       | auto                     | 0       |
|     xor_ln138_54_fu_1337_p2                                                                                                                                                        |     |        | xor_ln138_54    | xor       | auto                     | 0       |
|     xor_ln139_54_fu_1343_p2                                                                                                                                                        |     |        | xor_ln139_54    | xor       | auto                     | 0       |
|     xor_ln138_55_fu_1357_p2                                                                                                                                                        |     |        | xor_ln138_55    | xor       | auto                     | 0       |
|     xor_ln139_55_fu_1363_p2                                                                                                                                                        |     |        | xor_ln139_55    | xor       | auto                     | 0       |
|     xor_ln138_56_fu_1377_p2                                                                                                                                                        |     |        | xor_ln138_56    | xor       | auto                     | 0       |
|     xor_ln139_56_fu_1383_p2                                                                                                                                                        |     |        | xor_ln139_56    | xor       | auto                     | 0       |
|     xor_ln138_57_fu_1397_p2                                                                                                                                                        |     |        | xor_ln138_57    | xor       | auto                     | 0       |
|     xor_ln139_57_fu_1403_p2                                                                                                                                                        |     |        | xor_ln139_57    | xor       | auto                     | 0       |
|     xor_ln138_58_fu_1417_p2                                                                                                                                                        |     |        | xor_ln138_58    | xor       | auto                     | 0       |
|     xor_ln139_58_fu_1423_p2                                                                                                                                                        |     |        | xor_ln139_58    | xor       | auto                     | 0       |
|     xor_ln138_59_fu_1437_p2                                                                                                                                                        |     |        | xor_ln138_59    | xor       | auto                     | 0       |
|     xor_ln139_59_fu_1443_p2                                                                                                                                                        |     |        | xor_ln139_59    | xor       | auto                     | 0       |
|     xor_ln138_60_fu_1457_p2                                                                                                                                                        |     |        | xor_ln138_60    | xor       | auto                     | 0       |
|     xor_ln139_60_fu_1463_p2                                                                                                                                                        |     |        | xor_ln139_60    | xor       | auto                     | 0       |
|     xor_ln138_61_fu_1477_p2                                                                                                                                                        |     |        | xor_ln138_61    | xor       | auto                     | 0       |
|     xor_ln139_61_fu_1483_p2                                                                                                                                                        |     |        | xor_ln139_61    | xor       | auto                     | 0       |
|     xor_ln138_62_fu_1497_p2                                                                                                                                                        |     |        | xor_ln138_62    | xor       | auto                     | 0       |
|     xor_ln139_62_fu_1636_p2                                                                                                                                                        |     |        | xor_ln139_62    | xor       | auto                     | 0       |
|    + kpad_32_64_256_32_64_sha256_wrapper_Pipeline_VITIS_LOOP_127_2                                                                                                                 | 0   |        |                 |           |                          |         |
|      icmp_ln127_fu_80_p2                                                                                                                                                           |     |        | icmp_ln127      | seteq     | auto                     | 0       |
|      i_8_fu_86_p2                                                                                                                                                                  |     |        | i_8             | add       | fabric                   | 0       |
|   + msgHash_32_64_256_32_64_sha256_wrapper_s                                                                                                                                       | 0   |        |                 |           |                          |         |
|    + mergeKipad_32_64_256_64_s                                                                                                                                                     | 0   |        |                 |           |                          |         |
|      mergeKipadLenStrm_din                                                                                                                                                         |     |        | mergeKipadLen   | add       | fabric                   | 0       |
|      add_ln178_fu_159_p2                                                                                                                                                           |     |        | add_ln178       | add       | fabric                   | 0       |
|     + mergeKipad_32_64_256_64_Pipeline_VITIS_LOOP_169_2                                                                                                                            | 0   |        |                 |           |                          |         |
|       icmp_ln169_fu_84_p2                                                                                                                                                          |     |        | icmp_ln169      | seteq     | auto                     | 0       |
|       i_7_fu_90_p2                                                                                                                                                                 |     |        | i_7             | add       | fabric                   | 0       |
|     + mergeKipad_32_64_256_64_Pipeline_VITIS_LOOP_178_3                                                                                                                            | 0   |        |                 |           |                          |         |
|       icmp_ln178_fu_74_p2                                                                                                                                                          |     |        | icmp_ln178      | seteq     | auto                     | 0       |
|       add_ln178_fu_79_p2                                                                                                                                                           |     |        | add_ln178       | add       | fabric                   | 0       |
|    + hash                                                                                                                                                                          | 0   |        |                 |           |                          |         |
|     + sha256_top_32_256_s (grp_sha256_top_32_256_s_fu_30)                                                                                                                          | 0   |        |                 |           |                          |         |
|      + preProcessing (preProcessing_U0)                                                                                                                                            | 0   |        |                 |           |                          |         |
|        icmp_ln95_fu_366_p2                                                                                                                                                         |     |        | icmp_ln95       | setgt     | auto                     | 0       |
|        select_ln95_fu_372_p3                                                                                                                                                       |     |        | select_ln95     | select    | auto_sel                 | 0       |
|        blk_num_fu_380_p2                                                                                                                                                           |     |        | blk_num         | add       | fabric                   | 0       |
|        icmp_ln131_fu_423_p2                                                                                                                                                        |     |        | icmp_ln131      | seteq     | auto                     | 0       |
|        icmp_ln154_fu_428_p2                                                                                                                                                        |     |        | icmp_ln154      | setlt     | auto                     | 0       |
|        cmp275_fu_529_p2                                                                                                                                                            |     |        | cmp275          | seteq     | auto                     | 0       |
|        cmp281_fu_534_p2                                                                                                                                                            |     |        | cmp281          | seteq     | auto                     | 0       |
|        cmp298_fu_539_p2                                                                                                                                                            |     |        | cmp298          | seteq     | auto                     | 0       |
|        icmp_ln219_fu_544_p2                                                                                                                                                        |     |        | icmp_ln219      | seteq     | auto                     | 0       |
|        icmp_ln227_fu_607_p2                                                                                                                                                        |     |        | icmp_ln227      | setne     | auto                     | 0       |
|        or_ln227_fu_612_p2                                                                                                                                                          |     |        | or_ln227        | or        | auto                     | 0       |
|        select_ln227_fu_618_p3                                                                                                                                                      |     |        | select_ln227    | select    | auto_sel                 | 0       |
|       + preProcessing_Pipeline_LOOP_SHA256_GEN_FULL_BLKS (grp_preProcessing_Pipeline_LOOP_SHA256_GEN_FULL_BLKS_fu_270)                                                             | 0   |        |                 |           |                          |         |
|         icmp_ln101_fu_125_p2                                                                                                                                                       |     |        | icmp_ln101      | seteq     | auto                     | 0       |
|         j_2_fu_130_p2                                                                                                                                                              |     |        | j_2             | add       | fabric                   | 0       |
|       + preProcessing_Pipeline_LOOP_SHA256_GEN_COPY_TAIL_AND_ONE (grp_preProcessing_Pipeline_LOOP_SHA256_GEN_COPY_TAIL_AND_ONE_fu_279)                                             | 0   |        |                 |           |                          |         |
|         icmp_ln162_fu_338_p2                                                                                                                                                       |     |        | icmp_ln162      | seteq     | auto                     | 0       |
|         add_ln162_fu_344_p2                                                                                                                                                        |     |        | add_ln162       | add       | fabric                   | 0       |
|         icmp_ln165_fu_350_p2                                                                                                                                                       |     |        | icmp_ln165      | setlt     | auto                     | 0       |
|         icmp_ln173_fu_356_p2                                                                                                                                                       |     |        | icmp_ln173      | setgt     | auto                     | 0       |
|      + generateMsgSchedule (generateMsgSchedule_U0)                                                                                                                                | 0   |        |                 |           |                          |         |
|        icmp_ln537_fu_274_p2                                                                                                                                                        |     |        | icmp_ln537      | seteq     | auto                     | 0       |
|        i_fu_279_p2                                                                                                                                                                 |     |        | i               | add       | fabric                   | 0       |
|       + generateMsgSchedule_Pipeline_LOOP_SHA256_PREPARE_WT16 (grp_generateMsgSchedule_Pipeline_LOOP_SHA256_PREPARE_WT16_fu_214)                                                   | 0   |        |                 |           |                          |         |
|         icmp_ln547_fu_435_p2                                                                                                                                                       |     |        | icmp_ln547      | seteq     | auto                     | 0       |
|         add_ln547_fu_441_p2                                                                                                                                                        |     |        | add_ln547       | add       | fabric                   | 0       |
|         sparsemux_33_4_32_1_1_U61                                                                                                                                                  |     |        | Wt              | sparsemux | compactencoding_dontcare | 0       |
|       + generateMsgSchedule_Pipeline_LOOP_SHA256_PREPARE_WT64 (grp_generateMsgSchedule_Pipeline_LOOP_SHA256_PREPARE_WT64_fu_252)                                                   | 0   |        |                 |           |                          |         |
|         icmp_ln555_fu_517_p2                                                                                                                                                       |     |        | icmp_ln555      | seteq     | auto                     | 0       |
|         sparsemux_97_6_32_1_1_U96                                                                                                                                                  |     |        | tmp             | sparsemux | compactencoding_dontcare | 0       |
|         sparsemux_97_6_32_1_1_U97                                                                                                                                                  |     |        | tmp_s           | sparsemux | compactencoding_dontcare | 0       |
|         sparsemux_97_6_32_1_1_U98                                                                                                                                                  |     |        | tmp_64          | sparsemux | compactencoding_dontcare | 0       |
|         sparsemux_97_6_32_1_1_U99                                                                                                                                                  |     |        | tmp_65          | sparsemux | compactencoding_dontcare | 0       |
|         xor_ln557_fu_1581_p2                                                                                                                                                       |     |        | xor_ln557       | xor       | auto                     | 0       |
|         xor_ln557_1_fu_1587_p2                                                                                                                                                     |     |        | xor_ln557_1     | xor       | auto                     | 0       |
|         xor_ln557_2_fu_1593_p2                                                                                                                                                     |     |        | xor_ln557_2     | xor       | auto                     | 0       |
|         xor_ln557_3_fu_1599_p2                                                                                                                                                     |     |        | xor_ln557_3     | xor       | auto                     | 0       |
|         add_ln557_fu_1605_p2                                                                                                                                                       |     |        | add_ln557       | add       | fabric                   | 0       |
|         add_ln555_fu_1863_p2                                                                                                                                                       |     |        | add_ln555       | add       | fabric                   | 0       |
|      + sha256Digest_256_s (sha256Digest_256_U0)                                                                                                                                    | 0   |        |                 |           |                          |         |
|       + sha256Digest_256_Pipeline_LOOP_SHA256_DIGEST_NBLK_LOOP_SHA256_UPDATE_64_ROUNDS (grp_sha256Digest_256_Pipeline_LOOP_SHA256_DIGEST_NBLK_LOOP_SHA256_UPDATE_64_ROUNDS_fu_127) | 0   |        |                 |           |                          |         |
|         icmp_ln664_fu_654_p2                                                                                                                                                       |     |        | icmp_ln664      | seteq     | auto                     | 0       |
|         add_ln664_fu_659_p2                                                                                                                                                        |     |        | add_ln664       | add       | fabric                   | 0       |
|         icmp_ln681_fu_671_p2                                                                                                                                                       |     |        | icmp_ln681      | seteq     | auto                     | 0       |
|         select_ln664_fu_677_p3                                                                                                                                                     |     |        | select_ln664    | select    | auto_sel                 | 0       |
|         select_ln664_1_fu_1054_p3                                                                                                                                                  |     |        | select_ln664_1  | select    | auto_sel                 | 0       |
|         select_ln664_2_fu_1061_p3                                                                                                                                                  |     |        | select_ln664_2  | select    | auto_sel                 | 0       |
|         select_ln664_3_fu_1068_p3                                                                                                                                                  |     |        | select_ln664_3  | select    | auto_sel                 | 0       |
|         select_ln664_4_fu_1075_p3                                                                                                                                                  |     |        | select_ln664_4  | select    | auto_sel                 | 0       |
|         select_ln664_5_fu_1082_p3                                                                                                                                                  |     |        | select_ln664_5  | select    | auto_sel                 | 0       |
|         select_ln664_6_fu_1089_p3                                                                                                                                                  |     |        | select_ln664_6  | select    | auto_sel                 | 0       |
|         select_ln664_7_fu_1096_p3                                                                                                                                                  |     |        | select_ln664_7  | select    | auto_sel                 | 0       |
|         select_ln664_8_fu_1103_p3                                                                                                                                                  |     |        | select_ln664_8  | select    | auto_sel                 | 0       |
|         select_ln664_9_fu_1110_p3                                                                                                                                                  |     |        | select_ln664_9  | select    | auto_sel                 | 0       |
|         select_ln664_10_fu_1117_p3                                                                                                                                                 |     |        | select_ln664_10 | select    | auto_sel                 | 0       |
|         select_ln664_11_fu_1124_p3                                                                                                                                                 |     |        | select_ln664_11 | select    | auto_sel                 | 0       |
|         select_ln664_12_fu_1131_p3                                                                                                                                                 |     |        | select_ln664_12 | select    | auto_sel                 | 0       |
|         select_ln664_13_fu_1138_p3                                                                                                                                                 |     |        | select_ln664_13 | select    | auto_sel                 | 0       |
|         select_ln664_14_fu_1145_p3                                                                                                                                                 |     |        | select_ln664_14 | select    | auto_sel                 | 0       |
|         select_ln664_15_fu_1152_p3                                                                                                                                                 |     |        | select_ln664_15 | select    | auto_sel                 | 0       |
|         select_ln664_16_fu_1159_p3                                                                                                                                                 |     |        | select_ln664_16 | select    | auto_sel                 | 0       |
|         xor_ln583_fu_1208_p2                                                                                                                                                       |     |        | xor_ln583       | xor       | auto                     | 0       |
|         and_ln583_fu_1230_p2                                                                                                                                                       |     |        | and_ln583       | and       | auto                     | 0       |
|         and_ln583_1_fu_1236_p2                                                                                                                                                     |     |        | and_ln583_1     | and       | auto                     | 0       |
|         xor_ln583_1_fu_1250_p2                                                                                                                                                     |     |        | xor_ln583_1     | xor       | auto                     | 0       |
|         xor_ln583_2_fu_1256_p2                                                                                                                                                     |     |        | xor_ln583_2     | xor       | auto                     | 0       |
|         xor_ln583_3_fu_1262_p2                                                                                                                                                     |     |        | xor_ln583_3     | xor       | auto                     | 0       |
|         e_1_fu_1333_p2                                                                                                                                                             |     |        | e_1             | add       | fabric                   | 0       |
|         xor_ln594_fu_1339_p2                                                                                                                                                       |     |        | xor_ln594       | xor       | auto                     | 0       |
|         and_ln594_fu_1345_p2                                                                                                                                                       |     |        | and_ln594       | and       | auto                     | 0       |
|         and_ln594_1_fu_1351_p2                                                                                                                                                     |     |        | and_ln594_1     | and       | auto                     | 0       |
|         xor_ln594_1_fu_1373_p2                                                                                                                                                     |     |        | xor_ln594_1     | xor       | auto                     | 0       |
|         xor_ln594_2_fu_1387_p2                                                                                                                                                     |     |        | xor_ln594_2     | xor       | auto                     | 0       |
|         xor_ln594_3_fu_1393_p2                                                                                                                                                     |     |        | xor_ln594_3     | xor       | auto                     | 0       |
|         add_ln603_fu_685_p2                                                                                                                                                        |     |        | add_ln603       | add       | fabric                   | 0       |
|         t_1_fu_691_p3                                                                                                                                                              |     |        | t_1             | select    | auto_sel                 | 0       |
|         sparsemux_129_6_32_1_1_U122                                                                                                                                                |     |        | Kt_1            | sparsemux | compactencoding_dontcare | 0       |
|         add_ln687_fu_1411_p2                                                                                                                                                       |     |        | add_ln687       | add       | fabric                   | 0       |
|         add_ln688_fu_1417_p2                                                                                                                                                       |     |        | add_ln688       | add       | fabric                   | 0       |
|         add_ln689_fu_1423_p2                                                                                                                                                       |     |        | add_ln689       | add       | fabric                   | 0       |
|         add_ln690_fu_1429_p2                                                                                                                                                       |     |        | add_ln690       | add       | fabric                   | 0       |
|         add_ln691_fu_1435_p2                                                                                                                                                       |     |        | add_ln691       | add       | fabric                   | 0       |
|         add_ln692_fu_1441_p2                                                                                                                                                       |     |        | add_ln692       | add       | fabric                   | 0       |
|         add_ln693_fu_1447_p2                                                                                                                                                       |     |        | add_ln693       | add       | fabric                   | 0       |
|         add_ln694_fu_1453_p2                                                                                                                                                       |     |        | add_ln694       | add       | fabric                   | 0       |
|   + resHash_32_64_256_32_64_sha256_wrapper_s                                                                                                                                       | 0   |        |                 |           |                          |         |
|    + mergeKopad_32_64_256_32_64_s                                                                                                                                                  | 0   |        |                 |           |                          |         |
|     + mergeKopad_32_64_256_32_64_Pipeline_VITIS_LOOP_232_2                                                                                                                         | 0   |        |                 |           |                          |         |
|       icmp_ln232_fu_84_p2                                                                                                                                                          |     |        | icmp_ln232      | seteq     | auto                     | 0       |
|       i_5_fu_90_p2                                                                                                                                                                 |     |        | i_5             | add       | fabric                   | 0       |
|     + mergeKopad_32_64_256_32_64_Pipeline_VITIS_LOOP_238_3                                                                                                                         | 0   |        |                 |           |                          |         |
|       icmp_ln238_fu_84_p2                                                                                                                                                          |     |        | icmp_ln238      | seteq     | auto                     | 0       |
|       i_3_fu_90_p2                                                                                                                                                                 |     |        | i_3             | add       | fabric                   | 0       |
|    + hash_1                                                                                                                                                                        | 0   |        |                 |           |                          |         |
|     + sha256_top_32_256_s (grp_sha256_top_32_256_s_fu_30)                                                                                                                          | 0   |        |                 |           |                          |         |
|      + preProcessing (preProcessing_U0)                                                                                                                                            | 0   |        |                 |           |                          |         |
|        icmp_ln95_fu_366_p2                                                                                                                                                         |     |        | icmp_ln95       | setgt     | auto                     | 0       |
|        select_ln95_fu_372_p3                                                                                                                                                       |     |        | select_ln95     | select    | auto_sel                 | 0       |
|        blk_num_fu_380_p2                                                                                                                                                           |     |        | blk_num         | add       | fabric                   | 0       |
|        icmp_ln131_fu_423_p2                                                                                                                                                        |     |        | icmp_ln131      | seteq     | auto                     | 0       |
|        icmp_ln154_fu_428_p2                                                                                                                                                        |     |        | icmp_ln154      | setlt     | auto                     | 0       |
|        cmp275_fu_529_p2                                                                                                                                                            |     |        | cmp275          | seteq     | auto                     | 0       |
|        cmp281_fu_534_p2                                                                                                                                                            |     |        | cmp281          | seteq     | auto                     | 0       |
|        cmp298_fu_539_p2                                                                                                                                                            |     |        | cmp298          | seteq     | auto                     | 0       |
|        icmp_ln219_fu_544_p2                                                                                                                                                        |     |        | icmp_ln219      | seteq     | auto                     | 0       |
|        icmp_ln227_fu_607_p2                                                                                                                                                        |     |        | icmp_ln227      | setne     | auto                     | 0       |
|        or_ln227_fu_612_p2                                                                                                                                                          |     |        | or_ln227        | or        | auto                     | 0       |
|        select_ln227_fu_618_p3                                                                                                                                                      |     |        | select_ln227    | select    | auto_sel                 | 0       |
|       + preProcessing_Pipeline_LOOP_SHA256_GEN_FULL_BLKS (grp_preProcessing_Pipeline_LOOP_SHA256_GEN_FULL_BLKS_fu_270)                                                             | 0   |        |                 |           |                          |         |
|         icmp_ln101_fu_125_p2                                                                                                                                                       |     |        | icmp_ln101      | seteq     | auto                     | 0       |
|         j_2_fu_130_p2                                                                                                                                                              |     |        | j_2             | add       | fabric                   | 0       |
|       + preProcessing_Pipeline_LOOP_SHA256_GEN_COPY_TAIL_AND_ONE (grp_preProcessing_Pipeline_LOOP_SHA256_GEN_COPY_TAIL_AND_ONE_fu_279)                                             | 0   |        |                 |           |                          |         |
|         icmp_ln162_fu_338_p2                                                                                                                                                       |     |        | icmp_ln162      | seteq     | auto                     | 0       |
|         add_ln162_fu_344_p2                                                                                                                                                        |     |        | add_ln162       | add       | fabric                   | 0       |
|         icmp_ln165_fu_350_p2                                                                                                                                                       |     |        | icmp_ln165      | setlt     | auto                     | 0       |
|         icmp_ln173_fu_356_p2                                                                                                                                                       |     |        | icmp_ln173      | setgt     | auto                     | 0       |
|      + generateMsgSchedule (generateMsgSchedule_U0)                                                                                                                                | 0   |        |                 |           |                          |         |
|        icmp_ln537_fu_274_p2                                                                                                                                                        |     |        | icmp_ln537      | seteq     | auto                     | 0       |
|        i_fu_279_p2                                                                                                                                                                 |     |        | i               | add       | fabric                   | 0       |
|       + generateMsgSchedule_Pipeline_LOOP_SHA256_PREPARE_WT16 (grp_generateMsgSchedule_Pipeline_LOOP_SHA256_PREPARE_WT16_fu_214)                                                   | 0   |        |                 |           |                          |         |
|         icmp_ln547_fu_435_p2                                                                                                                                                       |     |        | icmp_ln547      | seteq     | auto                     | 0       |
|         add_ln547_fu_441_p2                                                                                                                                                        |     |        | add_ln547       | add       | fabric                   | 0       |
|         sparsemux_33_4_32_1_1_U61                                                                                                                                                  |     |        | Wt              | sparsemux | compactencoding_dontcare | 0       |
|       + generateMsgSchedule_Pipeline_LOOP_SHA256_PREPARE_WT64 (grp_generateMsgSchedule_Pipeline_LOOP_SHA256_PREPARE_WT64_fu_252)                                                   | 0   |        |                 |           |                          |         |
|         icmp_ln555_fu_517_p2                                                                                                                                                       |     |        | icmp_ln555      | seteq     | auto                     | 0       |
|         sparsemux_97_6_32_1_1_U96                                                                                                                                                  |     |        | tmp             | sparsemux | compactencoding_dontcare | 0       |
|         sparsemux_97_6_32_1_1_U97                                                                                                                                                  |     |        | tmp_s           | sparsemux | compactencoding_dontcare | 0       |
|         sparsemux_97_6_32_1_1_U98                                                                                                                                                  |     |        | tmp_64          | sparsemux | compactencoding_dontcare | 0       |
|         sparsemux_97_6_32_1_1_U99                                                                                                                                                  |     |        | tmp_65          | sparsemux | compactencoding_dontcare | 0       |
|         xor_ln557_fu_1581_p2                                                                                                                                                       |     |        | xor_ln557       | xor       | auto                     | 0       |
|         xor_ln557_1_fu_1587_p2                                                                                                                                                     |     |        | xor_ln557_1     | xor       | auto                     | 0       |
|         xor_ln557_2_fu_1593_p2                                                                                                                                                     |     |        | xor_ln557_2     | xor       | auto                     | 0       |
|         xor_ln557_3_fu_1599_p2                                                                                                                                                     |     |        | xor_ln557_3     | xor       | auto                     | 0       |
|         add_ln557_fu_1605_p2                                                                                                                                                       |     |        | add_ln557       | add       | fabric                   | 0       |
|         add_ln555_fu_1863_p2                                                                                                                                                       |     |        | add_ln555       | add       | fabric                   | 0       |
|      + sha256Digest_256_s (sha256Digest_256_U0)                                                                                                                                    | 0   |        |                 |           |                          |         |
|       + sha256Digest_256_Pipeline_LOOP_SHA256_DIGEST_NBLK_LOOP_SHA256_UPDATE_64_ROUNDS (grp_sha256Digest_256_Pipeline_LOOP_SHA256_DIGEST_NBLK_LOOP_SHA256_UPDATE_64_ROUNDS_fu_127) | 0   |        |                 |           |                          |         |
|         icmp_ln664_fu_654_p2                                                                                                                                                       |     |        | icmp_ln664      | seteq     | auto                     | 0       |
|         add_ln664_fu_659_p2                                                                                                                                                        |     |        | add_ln664       | add       | fabric                   | 0       |
|         icmp_ln681_fu_671_p2                                                                                                                                                       |     |        | icmp_ln681      | seteq     | auto                     | 0       |
|         select_ln664_fu_677_p3                                                                                                                                                     |     |        | select_ln664    | select    | auto_sel                 | 0       |
|         select_ln664_1_fu_1054_p3                                                                                                                                                  |     |        | select_ln664_1  | select    | auto_sel                 | 0       |
|         select_ln664_2_fu_1061_p3                                                                                                                                                  |     |        | select_ln664_2  | select    | auto_sel                 | 0       |
|         select_ln664_3_fu_1068_p3                                                                                                                                                  |     |        | select_ln664_3  | select    | auto_sel                 | 0       |
|         select_ln664_4_fu_1075_p3                                                                                                                                                  |     |        | select_ln664_4  | select    | auto_sel                 | 0       |
|         select_ln664_5_fu_1082_p3                                                                                                                                                  |     |        | select_ln664_5  | select    | auto_sel                 | 0       |
|         select_ln664_6_fu_1089_p3                                                                                                                                                  |     |        | select_ln664_6  | select    | auto_sel                 | 0       |
|         select_ln664_7_fu_1096_p3                                                                                                                                                  |     |        | select_ln664_7  | select    | auto_sel                 | 0       |
|         select_ln664_8_fu_1103_p3                                                                                                                                                  |     |        | select_ln664_8  | select    | auto_sel                 | 0       |
|         select_ln664_9_fu_1110_p3                                                                                                                                                  |     |        | select_ln664_9  | select    | auto_sel                 | 0       |
|         select_ln664_10_fu_1117_p3                                                                                                                                                 |     |        | select_ln664_10 | select    | auto_sel                 | 0       |
|         select_ln664_11_fu_1124_p3                                                                                                                                                 |     |        | select_ln664_11 | select    | auto_sel                 | 0       |
|         select_ln664_12_fu_1131_p3                                                                                                                                                 |     |        | select_ln664_12 | select    | auto_sel                 | 0       |
|         select_ln664_13_fu_1138_p3                                                                                                                                                 |     |        | select_ln664_13 | select    | auto_sel                 | 0       |
|         select_ln664_14_fu_1145_p3                                                                                                                                                 |     |        | select_ln664_14 | select    | auto_sel                 | 0       |
|         select_ln664_15_fu_1152_p3                                                                                                                                                 |     |        | select_ln664_15 | select    | auto_sel                 | 0       |
|         select_ln664_16_fu_1159_p3                                                                                                                                                 |     |        | select_ln664_16 | select    | auto_sel                 | 0       |
|         xor_ln583_fu_1208_p2                                                                                                                                                       |     |        | xor_ln583       | xor       | auto                     | 0       |
|         and_ln583_fu_1230_p2                                                                                                                                                       |     |        | and_ln583       | and       | auto                     | 0       |
|         and_ln583_1_fu_1236_p2                                                                                                                                                     |     |        | and_ln583_1     | and       | auto                     | 0       |
|         xor_ln583_1_fu_1250_p2                                                                                                                                                     |     |        | xor_ln583_1     | xor       | auto                     | 0       |
|         xor_ln583_2_fu_1256_p2                                                                                                                                                     |     |        | xor_ln583_2     | xor       | auto                     | 0       |
|         xor_ln583_3_fu_1262_p2                                                                                                                                                     |     |        | xor_ln583_3     | xor       | auto                     | 0       |
|         e_1_fu_1333_p2                                                                                                                                                             |     |        | e_1             | add       | fabric                   | 0       |
|         xor_ln594_fu_1339_p2                                                                                                                                                       |     |        | xor_ln594       | xor       | auto                     | 0       |
|         and_ln594_fu_1345_p2                                                                                                                                                       |     |        | and_ln594       | and       | auto                     | 0       |
|         and_ln594_1_fu_1351_p2                                                                                                                                                     |     |        | and_ln594_1     | and       | auto                     | 0       |
|         xor_ln594_1_fu_1373_p2                                                                                                                                                     |     |        | xor_ln594_1     | xor       | auto                     | 0       |
|         xor_ln594_2_fu_1387_p2                                                                                                                                                     |     |        | xor_ln594_2     | xor       | auto                     | 0       |
|         xor_ln594_3_fu_1393_p2                                                                                                                                                     |     |        | xor_ln594_3     | xor       | auto                     | 0       |
|         add_ln603_fu_685_p2                                                                                                                                                        |     |        | add_ln603       | add       | fabric                   | 0       |
|         t_1_fu_691_p3                                                                                                                                                              |     |        | t_1             | select    | auto_sel                 | 0       |
|         sparsemux_129_6_32_1_1_U122                                                                                                                                                |     |        | Kt_1            | sparsemux | compactencoding_dontcare | 0       |
|         add_ln687_fu_1411_p2                                                                                                                                                       |     |        | add_ln687       | add       | fabric                   | 0       |
|         add_ln688_fu_1417_p2                                                                                                                                                       |     |        | add_ln688       | add       | fabric                   | 0       |
|         add_ln689_fu_1423_p2                                                                                                                                                       |     |        | add_ln689       | add       | fabric                   | 0       |
|         add_ln690_fu_1429_p2                                                                                                                                                       |     |        | add_ln690       | add       | fabric                   | 0       |
|         add_ln691_fu_1435_p2                                                                                                                                                       |     |        | add_ln691       | add       | fabric                   | 0       |
|         add_ln692_fu_1441_p2                                                                                                                                                       |     |        | add_ln692       | add       | fabric                   | 0       |
|         add_ln693_fu_1447_p2                                                                                                                                                       |     |        | add_ln693       | add       | fabric                   | 0       |
|         add_ln694_fu_1453_p2                                                                                                                                                       |     |        | add_ln694       | add       | fabric                   | 0       |
+------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+-----+--------+-----------------+-----------+--------------------------+---------+


================================================================
== Storage Report
================================================================
+-----------------------------------------------------------+--------------+--------+------+------+--------+--------------------+--------+---------+------------------+
| Name                                                      | Usage        | Type   | BRAM | URAM | Pragma | Variable           | Impl   | Latency | Bitwidth, Depth, |
|                                                           |              |        |      |      |        |                    |        |         | Banks            |
+-----------------------------------------------------------+--------------+--------+------+------+--------+--------------------+--------+---------+------------------+
| + test_hmac_sha256                                        |              |        | 0    | 0    |        |                    |        |         |                  |
|  + hmacDataflow_32_64_256_32_64_sha256_wrapper_s          |              |        | 0    | 0    |        |                    |        |         |                  |
|    kipadStrm_U                                            | fifo channel | stream |      |      |        | kipadStrm          | lutram | 0       | 512, 4, 1        |
|    kopadStrm_U                                            | fifo channel | stream |      |      |        | kopadStrm          | lutram | 0       | 512, 4, 1        |
|    eKipadStrm_U                                           | fifo channel | stream |      |      |        | eKipadStrm         | lutram | 0       | 1, 4, 1          |
|    kopad2Strm_U                                           | fifo channel | stream |      |      |        | kopad2Strm         | lutram | 0       | 512, 4, 1        |
|    msgHashStrm_U                                          | fifo channel | stream |      |      |        | msgHashStrm        | lutram | 0       | 256, 4, 1        |
|    eMsgHashStrm_U                                         | fifo channel | stream |      |      |        | eMsgHashStrm       | lutram | 0       | 1, 4, 1          |
|   + msgHash_32_64_256_32_64_sha256_wrapper_s              |              |        | 0    | 0    |        |                    |        |         |                  |
|     mergeKipadStrm_U                                      | fifo channel | stream |      |      |        | mergeKipadStrm     | lutram | 0       | 32, 128, 1       |
|     mergeKipadLenStrm_U                                   | fifo channel | stream |      |      |        | mergeKipadLenStrm  | lutram | 0       | 64, 4, 1         |
|     eMergeKipadLenStrm_U                                  | fifo channel | stream |      |      |        | eMergeKipadLenStrm | lutram | 0       | 1, 4, 1          |
|    + hash                                                 |              |        | 0    | 0    |        |                    |        |         |                  |
|     + sha256_top_32_256_s (grp_sha256_top_32_256_s_fu_30) |              |        | 0    | 0    |        |                    |        |         |                  |
|       blk_strm_U                                          | fifo channel | stream |      |      |        | blk_strm           | lutram | 0       | 512, 32, 1       |
|       nblk_strm_U                                         | fifo channel | stream |      |      |        | nblk_strm          | lutram | 0       | 64, 32, 1        |
|       end_nblk_strm_U                                     | fifo channel | stream |      |      |        | end_nblk_strm      | lutram | 0       | 1, 32, 1         |
|       nblk_strm1_U                                        | fifo channel | stream |      |      |        | nblk_strm1         | lutram | 0       | 64, 32, 1        |
|       end_nblk_strm1_U                                    | fifo channel | stream |      |      |        | end_nblk_strm1     | lutram | 0       | 1, 32, 1         |
|       nblk_strm2_U                                        | fifo channel | stream |      |      |        | nblk_strm2         | lutram | 0       | 64, 32, 1        |
|       end_nblk_strm2_U                                    | fifo channel | stream |      |      |        | end_nblk_strm2     | lutram | 0       | 1, 32, 1         |
|       w_strm_U                                            | fifo channel | stream |      |      |        | w_strm             | lutram | 0       | 32, 32, 1        |
|   + resHash_32_64_256_32_64_sha256_wrapper_s              |              |        | 0    | 0    |        |                    |        |         |                  |
|     mergeKopadStrm_U                                      | fifo channel | stream |      |      |        | mergeKopadStrm     | lutram | 0       | 32, 4, 1         |
|     mergeKopadLenStrm_U                                   | fifo channel | stream |      |      |        | mergeKopadLenStrm  | lutram | 0       | 64, 4, 1         |
|     eMergeKopadLenStrm_U                                  | fifo channel | stream |      |      |        | eMergeKopadLenStrm | lutram | 0       | 1, 4, 1          |
|    + hash_1                                               |              |        | 0    | 0    |        |                    |        |         |                  |
|     + sha256_top_32_256_s (grp_sha256_top_32_256_s_fu_30) |              |        | 0    | 0    |        |                    |        |         |                  |
|       blk_strm_U                                          | fifo channel | stream |      |      |        | blk_strm           | lutram | 0       | 512, 32, 1       |
|       nblk_strm_U                                         | fifo channel | stream |      |      |        | nblk_strm          | lutram | 0       | 64, 32, 1        |
|       end_nblk_strm_U                                     | fifo channel | stream |      |      |        | end_nblk_strm      | lutram | 0       | 1, 32, 1         |
|       nblk_strm1_U                                        | fifo channel | stream |      |      |        | nblk_strm1         | lutram | 0       | 64, 32, 1        |
|       end_nblk_strm1_U                                    | fifo channel | stream |      |      |        | end_nblk_strm1     | lutram | 0       | 1, 32, 1         |
|       nblk_strm2_U                                        | fifo channel | stream |      |      |        | nblk_strm2         | lutram | 0       | 64, 32, 1        |
|       end_nblk_strm2_U                                    | fifo channel | stream |      |      |        | end_nblk_strm2     | lutram | 0       | 1, 32, 1         |
|       w_strm_U                                            | fifo channel | stream |      |      |        | w_strm             | lutram | 0       | 32, 32, 1        |
+-----------------------------------------------------------+--------------+--------+------+------+--------+--------------------+--------+---------+------------------+


================================================================
== Pragma Report
================================================================
* Valid Pragma Syntax
+-----------------+---------------------------------------------------------+------------------------------------------------------------------------+
| Type            | Options                                                 | Location                                                               |
+-----------------+---------------------------------------------------------+------------------------------------------------------------------------+
| pipeline        | II = 1                                                  | ../../../include/xf_security/hmac.hpp:58 in genpad                     |
| unroll          |                                                         | ../../../include/xf_security/hmac.hpp:65 in genpad                     |
| unroll          |                                                         | ../../../include/xf_security/hmac.hpp:70 in genpad                     |
| dataflow        |                                                         | ../../../include/xf_security/hmac.hpp:87 in kpadhash                   |
| stream          | variable = eKeyStrm depth = 4                           | ../../../include/xf_security/hmac.hpp:90 in kpadhash                   |
| bind_storage    | variable = eKeyStrm type = fifo impl = lutram           | ../../../include/xf_security/hmac.hpp:92 in kpadhash                   |
| stream          | variable = keyLenStrm depth = 4                         | ../../../include/xf_security/hmac.hpp:95 in kpadhash                   |
| bind_storage    | variable = keyLenStrm type = fifo impl = lutram         | ../../../include/xf_security/hmac.hpp:97 in kpadhash                   |
| stream          | variable = keyHashStrm depth = 4                        | ../../../include/xf_security/hmac.hpp:100 in kpadhash                  |
| bind_storage    | variable = keyHashStrm type = fifo impl = lutram        | ../../../include/xf_security/hmac.hpp:102 in kpadhash                  |
| stream          | variable = ekeyHashStrm depth = 4                       | ../../../include/xf_security/hmac.hpp:105 in kpadhash                  |
| bind_storage    | variable = ekeyHashStrm type = fifo impl = lutram       | ../../../include/xf_security/hmac.hpp:107 in kpadhash                  |
| pipeline        | II = 1                                                  | ../../../include/xf_security/hmac.hpp:128 in kpad                      |
| unroll          |                                                         | ../../../include/xf_security/hmac.hpp:137 in kpad                      |
| pipeline        | II = 1                                                  | ../../../include/xf_security/hmac.hpp:170 in mergekipad                |
| pipeline        | II = 1                                                  | ../../../include/xf_security/hmac.hpp:179 in mergekipad                |
| dataflow        |                                                         | ../../../include/xf_security/hmac.hpp:195 in msghash                   |
| stream          | variable = mergeKipadStrm depth = 128                   | ../../../include/xf_security/hmac.hpp:198 in msghash                   |
| bind_storage    | variable = mergeKipadStrm type = fifo impl = lutram     | ../../../include/xf_security/hmac.hpp:200 in msghash                   |
| stream          | variable = mergeKipadLenStrm depth = 4                  | ../../../include/xf_security/hmac.hpp:203 in msghash                   |
| bind_storage    | variable = mergeKipadLenStrm type = fifo impl = lutram  | ../../../include/xf_security/hmac.hpp:205 in msghash                   |
| stream          | variable = eMergeKipadLenStrm depth = 4                 | ../../../include/xf_security/hmac.hpp:208 in msghash                   |
| bind_storage    | variable = eMergeKipadLenStrm type = fifo impl = lutram | ../../../include/xf_security/hmac.hpp:210 in msghash                   |
| pipeline        | II = 1                                                  | ../../../include/xf_security/hmac.hpp:233 in mergekopad                |
| pipeline        | II = 1                                                  | ../../../include/xf_security/hmac.hpp:239 in mergekopad                |
| dataflow        |                                                         | ../../../include/xf_security/hmac.hpp:253 in reshash                   |
| stream          | variable = mergeKopadStrm depth = 4                     | ../../../include/xf_security/hmac.hpp:256 in reshash                   |
| bind_storage    | variable = mergeKopadStrm type = fifo impl = lutram     | ../../../include/xf_security/hmac.hpp:258 in reshash                   |
| stream          | variable = mergeKopadLenStrm depth = 4                  | ../../../include/xf_security/hmac.hpp:261 in reshash                   |
| bind_storage    | variable = mergeKopadLenStrm type = fifo impl = lutram  | ../../../include/xf_security/hmac.hpp:263 in reshash                   |
| stream          | variable = eMergeKopadLenStrm depth = 4                 | ../../../include/xf_security/hmac.hpp:266 in reshash                   |
| bind_storage    | variable = eMergeKopadLenStrm type = fifo impl = lutram | ../../../include/xf_security/hmac.hpp:268 in reshash                   |
| dataflow        |                                                         | ../../../include/xf_security/hmac.hpp:283 in hmacdataflow              |
| stream          | variable = eKipadStrm depth = 4                         | ../../../include/xf_security/hmac.hpp:285 in hmacdataflow              |
| bind_storage    | variable = eKipadStrm type = fifo impl = lutram         | ../../../include/xf_security/hmac.hpp:287 in hmacdataflow              |
| stream          | variable = kipadStrm depth = 4                          | ../../../include/xf_security/hmac.hpp:290 in hmacdataflow              |
| bind_storage    | variable = kipadStrm type = fifo impl = lutram          | ../../../include/xf_security/hmac.hpp:292 in hmacdataflow              |
| stream          | variable = kopadStrm depth = 4                          | ../../../include/xf_security/hmac.hpp:295 in hmacdataflow              |
| bind_storage    | variable = kopadStrm type = fifo impl = lutram          | ../../../include/xf_security/hmac.hpp:297 in hmacdataflow              |
| stream          | variable = kopad2Strm depth = 4                         | ../../../include/xf_security/hmac.hpp:300 in hmacdataflow              |
| bind_storage    | variable = kopad2Strm type = fifo impl = lutram         | ../../../include/xf_security/hmac.hpp:302 in hmacdataflow              |
| stream          | variable = msgHashStrm depth = 4                        | ../../../include/xf_security/hmac.hpp:305 in hmacdataflow              |
| bind_storage    | variable = msgHashStrm type = fifo impl = lutram        | ../../../include/xf_security/hmac.hpp:307 in hmacdataflow              |
| stream          | variable = eMsgHashStrm depth = 4                       | ../../../include/xf_security/hmac.hpp:310 in hmacdataflow              |
| bind_storage    | variable = eMsgHashStrm type = fifo impl = lutram       | ../../../include/xf_security/hmac.hpp:312 in hmacdataflow              |
| pipeline        | II = 16                                                 | ../../../include/xf_security/sha224_256.hpp:103 in preprocessing       |
| loop_tripcount  | min = 0 max = 1                                         | ../../../include/xf_security/sha224_256.hpp:104 in preprocessing       |
| array_partition | variable = b0.M complete                                | ../../../include/xf_security/sha224_256.hpp:107 in preprocessing       |
| unroll          |                                                         | ../../../include/xf_security/sha224_256.hpp:112 in preprocessing       |
| array_partition | variable = b.M complete                                 | ../../../include/xf_security/sha224_256.hpp:136 in preprocessing       |
| unroll          |                                                         | ../../../include/xf_security/sha224_256.hpp:143 in preprocessing       |
| array_partition | variable = b.M complete                                 | ../../../include/xf_security/sha224_256.hpp:159 in preprocessing       |
| pipeline        |                                                         | ../../../include/xf_security/sha224_256.hpp:164 in preprocessing       |
| array_partition | variable = b.M complete                                 | ../../../include/xf_security/sha224_256.hpp:213 in preprocessing       |
| unroll          |                                                         | ../../../include/xf_security/sha224_256.hpp:218 in preprocessing       |
| array_partition | variable = b1.M complete                                | ../../../include/xf_security/sha224_256.hpp:259 in preprocessing       |
| unroll          |                                                         | ../../../include/xf_security/sha224_256.hpp:262 in preprocessing       |
| pipeline        | II = 16                                                 | ../../../include/xf_security/sha224_256.hpp:311 in preprocessing       |
| loop_tripcount  | min = 0 max = 1                                         | ../../../include/xf_security/sha224_256.hpp:312 in preprocessing       |
| array_partition | variable = b0.M complete                                | ../../../include/xf_security/sha224_256.hpp:315 in preprocessing       |
| unroll          |                                                         | ../../../include/xf_security/sha224_256.hpp:321 in preprocessing       |
| array_partition | variable = b.M complete                                 | ../../../include/xf_security/sha224_256.hpp:354 in preprocessing       |
| unroll          |                                                         | ../../../include/xf_security/sha224_256.hpp:361 in preprocessing       |
| array_partition | variable = b.M complete                                 | ../../../include/xf_security/sha224_256.hpp:378 in preprocessing       |
| pipeline        |                                                         | ../../../include/xf_security/sha224_256.hpp:383 in preprocessing       |
| array_partition | variable = b1.M complete                                | ../../../include/xf_security/sha224_256.hpp:483 in preprocessing       |
| unroll          |                                                         | ../../../include/xf_security/sha224_256.hpp:486 in preprocessing       |
| loop_tripcount  | min = 1 max = 1 avg = 1                                 | ../../../include/xf_security/sha224_256.hpp:514 in dup_strm            |
| pipeline        | II = 1                                                  | ../../../include/xf_security/sha224_256.hpp:515 in dup_strm            |
| loop_tripcount  | min = 1 max = 1                                         | ../../../include/xf_security/sha224_256.hpp:538 in generatemsgschedule |
| array_partition | variable = blk.M complete                               | ../../../include/xf_security/sha224_256.hpp:540 in generatemsgschedule |
| array_partition | variable = W complete                                   | ../../../include/xf_security/sha224_256.hpp:544 in generatemsgschedule |
| pipeline        | II = 1                                                  | ../../../include/xf_security/sha224_256.hpp:548 in generatemsgschedule |
| pipeline        | II = 1                                                  | ../../../include/xf_security/sha224_256.hpp:556 in generatemsgschedule |
| inline          |                                                         | ../../../include/xf_security/sha224_256.hpp:578 in sha256_iter         |
| array_partition | variable = K complete                                   | ../../../include/xf_security/sha224_256.hpp:632 in sha256digest        |
| loop_tripcount  | min = 1 max = 1                                         | ../../../include/xf_security/sha224_256.hpp:636 in sha256digest        |
| array_partition | variable = H complete                                   | ../../../include/xf_security/sha224_256.hpp:642 in sha256digest        |
| loop_tripcount  | min = 1 max = 1                                         | ../../../include/xf_security/sha224_256.hpp:665 in sha256digest        |
| pipeline        | II = 1                                                  | ../../../include/xf_security/sha224_256.hpp:682 in sha256digest        |
| unroll          |                                                         | ../../../include/xf_security/sha224_256.hpp:701 in sha256digest        |
| unroll          |                                                         | ../../../include/xf_security/sha224_256.hpp:706 in sha256digest        |
| dataflow        |                                                         | ../../../include/xf_security/sha224_256.hpp:731 in sha256_top          |
| stream          | variable = blk_strm depth = 32                          | ../../../include/xf_security/sha224_256.hpp:734 in sha256_top          |
| bind_storage    | variable = blk_strm type = fifo impl = lutram           | ../../../include/xf_security/sha224_256.hpp:736 in sha256_top          |
| stream          | variable = nblk_strm depth = 32                         | ../../../include/xf_security/sha224_256.hpp:740 in sha256_top          |
| bind_storage    | variable = nblk_strm type = fifo impl = lutram          | ../../../include/xf_security/sha224_256.hpp:742 in sha256_top          |
| stream          | variable = nblk_strm1 depth = 32                        | ../../../include/xf_security/sha224_256.hpp:745 in sha256_top          |
| bind_storage    | variable = nblk_strm1 type = fifo impl = lutram         | ../../../include/xf_security/sha224_256.hpp:747 in sha256_top          |
| stream          | variable = nblk_strm2 depth = 32                        | ../../../include/xf_security/sha224_256.hpp:750 in sha256_top          |
| bind_storage    | variable = nblk_strm2 type = fifo impl = lutram         | ../../../include/xf_security/sha224_256.hpp:752 in sha256_top          |
| stream          | variable = end_nblk_strm depth = 32                     | ../../../include/xf_security/sha224_256.hpp:756 in sha256_top          |
| bind_storage    | variable = end_nblk_strm type = fifo impl = lutram      | ../../../include/xf_security/sha224_256.hpp:758 in sha256_top          |
| stream          | variable = end_nblk_strm1 depth = 32                    | ../../../include/xf_security/sha224_256.hpp:761 in sha256_top          |
| bind_storage    | variable = end_nblk_strm1 type = fifo impl = lutram     | ../../../include/xf_security/sha224_256.hpp:763 in sha256_top          |
| stream          | variable = end_nblk_strm2 depth = 32                    | ../../../include/xf_security/sha224_256.hpp:766 in sha256_top          |
| bind_storage    | variable = end_nblk_strm2 type = fifo impl = lutram     | ../../../include/xf_security/sha224_256.hpp:768 in sha256_top          |
| stream          | variable = w_strm depth = 32                            | ../../../include/xf_security/sha224_256.hpp:772 in sha256_top          |
| bind_storage    | variable = w_strm type = fifo impl = lutram             | ../../../include/xf_security/sha224_256.hpp:774 in sha256_top          |
| stream          | variable = keyStrm depth = 128                          | test.cpp:214 in main                                                   |
| stream          | variable = lenKeyStrm depth = 128                       | test.cpp:216 in main                                                   |
| stream          | variable = msgStrm depth = 128                          | test.cpp:218 in main                                                   |
| stream          | variable = lenMsgStrm depth = 128                       | test.cpp:220 in main                                                   |
| stream          | variable = endLenStrm depth = 128                       | test.cpp:222 in main                                                   |
| stream          | variable = hshStrm depth = 128                          | test.cpp:224 in main                                                   |
| stream          | variable = endHshStrm depth = 128                       | test.cpp:226 in main                                                   |
+-----------------+---------------------------------------------------------+------------------------------------------------------------------------+



```

### Analysis Tasks:
1. Extract key metrics:
   - Estimated Clock Period (ns)
   - Target Clock Period (ns)
   - Worst Negative Slack (WNS)
   - Latency (min/max cycles)
   - Interval (II)
   - Resource usage (LUT, FF, DSP, BRAM)

2. Identify bottlenecks:
   - Which loops have II > 1? Why?
   - Which modules consume most resources?
   - Is timing met? If not, what's the critical path?

3. Suggest optimizations:
   - Specific pragmas to reduce critical path
   - Loop transformations to improve II
   - Resource optimizations (BRAM vs LUTRAM, DSP mapping)

### Output Format:
```
## Metrics
- Estimated Clock: X.XX ns
- Target Clock: X.XX ns
- Slack: X.XX ns (PASS/FAIL)
- Latency: XXX cycles
- T_exec: X.XX × XXX = XXXX.XX

## Resources
- LUT: XXX / 53200 (X.X%)
- DSP: XX / 220 (X.X%)
- BRAM: XX / 280 (X.X%)

## Bottlenecks
1. [Function/Loop Name]: II=X, reason
2. ...

## Recommendations
1. [Specific pragma] in [location] to [achieve goal]
2. ...
```
