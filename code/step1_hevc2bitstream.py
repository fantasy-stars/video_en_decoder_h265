import random
import os
import numpy as np
from scipy.io import savemat
from utils import read_h265_file


if __name__=='__main__':
    # 调用示例
    ori_root_file='../data/'
    H_265_file=os.path.join(ori_root_file, 'demo_crf28.hevc')
    print('read h265 file...')
    file_content=read_h265_file(H_265_file)
    print(file_content[:5])

    # # 将每个字节转换为8位二进制字符串，并连接成一个长的比特字符串
    bit_string = ''.join(f'{byte:08b}' for byte in file_content)
    # 将比特字符串转换为NumPy向量
    bit_vector = np.array([int(bit) for bit in bit_string], dtype=np.int8)

    np.save(os.path.join(ori_root_file,'ori_crf28_notpad_vector_{}.npy'.format(bit_vector.shape[0])),bit_vector)
    savemat(os.path.join(ori_root_file,'ori_crf28_notpad_vector_{}.mat'.format(bit_vector.shape[0])), {'array': bit_vector})  
