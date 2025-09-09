import random
import os
import numpy as np

# def flip_bits(byte_data, p):
#     # 将字节数据转换为二进制字符串
#     binary_str = ''.join(format(byte, '08b') for byte in byte_data)
    
#     # 对每个比特进行随机扰动
#     flipped_bits = ''.join(bit if random.uniform(0,1) > p else ('0' if bit == '1' else '1') for bit in binary_str)
    
#     # 将扰动后的二进制字符串重新转换为字节数据
#     flipped_bytes = bytes(int(flipped_bits[i:i+8], 2) for i in range(0, len(flipped_bits), 8))
    
#     return flipped_bytes

def save_to_binary_file(file_path, byte_data):
    # 打开文件，如果不存在则创建，写入二进制模式
    with open(file_path, 'ab' if os.path.exists(file_path) else 'wb') as file:
        # 将字节数据写入文件
        file.write(byte_data)

# 给定.hevc文件，返回读取的字节数据
def read_h265_file(file_path):
    with open(file_path, 'rb') as file:
        # 读取文件内容
        file_content = file.read()
        # 获取文件长度
        file_length = len(file_content)
        print(f'文件长度为 {file_length} 字节')

        # print(file_length*8/(64**2))

        # 读取文件内容的前100个字节，并以16进制表示输出
        # hex_content = ' '.join(f'{byte:02X}' for byte in file_content[:10])
        # print(f'文件内容的前100个字节（16进制表示）：{hex_content}')

        # bin_content = ' '.join(format(byte, '08b') for byte in file_content[:10])
        # print(f'文件内容的前一部分字节(2进制表示): {bin_content}')

        return file_content

def numpy_to_bytes(numpy_array):
    # 确保 numpy_array 是一维的
    if numpy_array.ndim != 1:
        raise ValueError("Input numpy array must be one-dimensional")
    
    # 获取数组长度
    # length = len(numpy_array)
    
    # # 计算需要填充的 0 的个数，使其长度成为 8 的倍数
    # padding_length = (8 - length % 8) % 8
    
    # # 填充 0
    # padded_array = np.pad(numpy_array, (0, padding_length), 'constant')
    
    # # 将数组重塑为 (n, 8) 的形状
    # reshaped_array = padded_array.reshape(-1, 8)

    reshaped_array = numpy_array.reshape(-1, 8)
    
    # 初始化字节列表
    byte_list = []
    
    # 遍历每一行，将其转换为一个字节
    for row in reshaped_array:
        # 将 0 和 1 的数组转换为二进制字符串，然后转换为整数
        byte = int(''.join(row.astype(str)), 2)
        # 将整数转换为字节并添加到字节列表中
        byte_list.append(byte)
    
    # 将字节列表转换为 bytes 对象
    byte_data = bytes(byte_list)
    
    return byte_data

'''
----------------------------------------------------------
import numpy as np
from scipy.io import savemat
# 创建一个长度为1000的一维数组
array = np.arange(1000)
# 将数组保存为.mat文件
savemat('array.mat', {'array': array})

% 读取.mat文件
data = load('array.mat');
% 获取数组
array = data.array;
----------------------------------------------------------
% 创建一个1000*1的int8型数组
array = int8(randi([-128, 127], 1000, 1));
% 保存数组到.mat文件
save('int8_array.mat', 'array');

import scipy.io
import numpy as np
# 读取.mat文件
mat_data = scipy.io.loadmat('int8_array.mat')
# 获取数组
array = mat_data['array'].flatten()
# 转换为NumPy数组
numpy_array = np.array(array, dtype=np.int8)
# 检查数组大小和类型
print(numpy_array.shape)
print(numpy_array.dtype)
----------------------------------------------------------
'''



if __name__=='__main__':
    # 调用示例
    H_265_file='../source_data/myvideo_13s_crf28.hevc'
    print('read_h265_file(H_265_file)...')
    file_content=read_h265_file(H_265_file)
    print(file_content[:5])

    # # 将每个字节转换为8位二进制字符串，并连接成一个长的比特字符串
    bit_string = ''.join(f'{byte:08b}' for byte in file_content)
    # 将比特字符串转换为NumPy向量
    bit_vector = np.array([int(bit) for bit in bit_string], dtype=np.uint8)
    print(bit_vector[:12])
    print(bit_vector.shape[0]//8)