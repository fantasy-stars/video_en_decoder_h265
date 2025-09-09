# 样例运行步骤

本示例演示了从 H.265 编码视频到经过 LDPC 编码、信道模拟、再解码还原的完整流程。

## 操作步骤

1. **视频编码**  
   使用 H.265 对目标 `.mp4` 视频进行编码，生成 `.hevc` 文件。  
   👉 参考 [data/h265_readme.txt](data/h265_readme.txt)

2. **比特流转换**  
   运行 `step1_hevc2bitstream.py`  
   将 `.hevc` 文件转换为二进制比特流。

3. **LDPC 编码**  
   运行 `step2_ldpc_encoding.m`  
   对比特流进行 LDPC 编码。

4. **信道误码模拟**  
   运行 `step3_simulated_channel_ber.m`  
   随机翻转部分比特，以模拟实际传输过程中的 BER（误码率）。

5. **LDPC 解码**  
   运行 `step4_ldpc_decoding.m`  
   对受损比特流进行 LDPC 解码。

6. **比特流还原**  
   运行 `step5_bitstream2hevc.py`  
   将解码后的比特流保存为 `.hevc` 文件。

7. **视频解码**  
   对生成的 `.hevc` 文件进行 H.265 解码，恢复为 `.mp4` 视频。  
   👉 参考 [data/h265_readme.txt](data/h265_readme.txt)

---

## 文件说明
- `step1_hevc2bitstream.py`：HEVC 转比特流  
- `step2_ldpc_encoding.m`：LDPC 编码  
- `step3_simulated_channel_ber.m`：误码模拟  
- `step4_ldpc_decoding.m`：LDPC 解码  
- `step5_bitstream2hevc.py`：比特流转 HEVC  
