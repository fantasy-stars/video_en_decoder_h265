样例运行步骤

step0: 对目标mp4视频进行h.265编码，得到.hevc文件（参见data\h265_readme.txt）
step1: 运行step1_hevc2bitstream.py，将.hevc文件转为二进制比特流
step2：运行step2_ldpc_encoding.m，进行LDPC编码
step3：运行step3_simulated_channel_ber.m，随机翻转一些比特，模拟实际传输的BER误差
step4：运行step4_ldpc_decoding.m，进行LDPC解码
step5：运行step5_bitstream2hevc.py，将解码后的比特流保存成.hevc文件
step6：对.hevc进行h.265解码，得到.mp4文件（参见data\h265_readme.txt）

