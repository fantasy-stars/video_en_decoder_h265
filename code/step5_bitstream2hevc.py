import random
import os
import numpy as np
import scipy
from utils import save_to_binary_file,numpy_to_bytes


if __name__=='__main__':
    # 读取.mat文件
    mat_data = scipy.io.loadmat('../data/output_crf28_vector_22080520.mat')
   
    # 获取数组
    recover_data = mat_data['output'].flatten()
    BER=mat_data['BER'].flatten()[0]
    # 转换为NumPy数组
    recover_data = np.array(recover_data, dtype=np.int8)
    # 检查数组大小和类型
    print(recover_data.shape,BER)

    # 检查BER
    ori_npy_data=np.load('../data/ori_crf28_notpad_vector_22080520.npy')
    acc=np.mean(ori_npy_data.flatten()==recover_data.flatten())
    assert abs(1-acc-BER)<1e-10

    recover_bytes=numpy_to_bytes(recover_data)

    save_to_binary_file('../data/demo_crf28_recovered_acc_{:.7f}.hevc'.format(acc), recover_bytes)
   
   