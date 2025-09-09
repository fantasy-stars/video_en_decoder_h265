clear; close all; clc;

%% 读取保存的LDPC编码后的比特流

% filename = ['../data/ori_crf28_ldpc_encoded_vector_' num2str(length(coded)) '.mat'];  % 构建文件名
% save(filename, 'coded');  % 保存编码后的比特流

load('../data/ori_crf28_ldpc_encoded_vector_29442048.mat', 'coded');

%% 模拟BER：随机翻转部分比特
L = numel(coded);
% 模拟BER
p = 3.8e-3;
numFlip = floor(L * p);
flipIdx = randperm(L, numFlip);
rxBits = coded;
rxBits(flipIdx) = ~rxBits(flipIdx);

% 保存仿真接收端解码的比特流
filename = ['../data/ori_crf28_rxdata_vector_' num2str(length(rxBits)) '.mat'];  % 构建文件名
save(filename, 'rxBits');  % 保存编码后的比特流
