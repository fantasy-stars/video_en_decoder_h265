clear; close all; clc;

%% 读取rxdata
% filename = ['../data/ori_crf28_rxdata_vector_' num2str(length(rxBits)) '.mat'];  % 构建文件名
% save(filename, 'rxBits');  % 保存编码后的比特流

load('../data/ori_crf28_rxdata_vector_29442048.mat', 'rxBits');

%% 构建 3/4 码率的准循环 LDPC
% save(filename, 'coded','P','Z','k','n','Nin','padLen');
load('../data/ori_crf28_ldpc_encoded_vector_29442048.mat');

H = ldpcQuasiCyclicMatrix(Z, P);          % 校验矩阵
cfgDec = ldpcDecoderConfig(H);            % ★ 解码配置（关键修正）

rate = k/n;
fprintf('LDPC: k = %d, n = %d, rate = %.4f\n', k, n, rate); % 约 0.75

%% 将输入序列按码长分块，并准备软信息LLR
rxBits = rxBits(:);                        % 列向量
numTotal = numel(rxBits);
numCW = floor(numTotal / n);

rxUse = rxBits(1:numCW*n);
rxMat = reshape(rxUse, n, numCW);          % 每列一个码字

% 判断输入是硬判(0/1)还是软信息(含负值/非0-1)
isBinary = all( (rxMat(:) == 0) | (rxMat(:) == 1) );

if isBinary
    % 若是硬判0/1，构造等幅LLR（0 -> +L，1 -> -L）
    L = 6;  % 经验幅度（可根据SNR调大/调小，例如 4~10）
    llrMat = (1 - 2*double(rxMat)) * L;
else
    % 假定输入已是LLR或软度量（>0偏0，<0偏1）
    llrMat = double(rxMat);
end

%% 逐块LDPC解码
maxIter = 50;                               % 最大迭代次数
% ldpcDecode 输出为码字比特（系统码），取前k位为信息比特
decInfoBits = false(k*numCW, 1);

for i = 1:numCW
    % 注意：ldpcDecode 的输入是当前码字 n×1 的LLR列向量
    cwLLR = llrMat(:, i);
    % 返回的是估计的码字比特（逻辑或double 0/1）
    decCW = ldpcDecode(cwLLR, cfgDec, maxIter);
    % 取系统码的前k位作为信息比特
    decInfoBits((i-1)*k + (1:k)) = logical(decCW(1:k));
end

output=decInfoBits(1:Nin); % 去除padLen

%% 结果与保存
fprintf('解码完成：共 %d 个码字，输出信息比特总长 = %d。\n', numCW, numel(decInfoBits));

%% 计算LDPC解码后BER
% 读取原始比特流
inFile = '../data/ori_crf28_notpad_vector_22080520.mat';
data_struct = load(inFile);
data = int8(data_struct.array');
input = logical(data(:)); 

numErr = sum(xor(output, input));
BER = numErr / Nin;

fprintf('Bit Errors = %d, BER = %.6e\n', numErr, BER);

filename = ['../data/output_crf28_vector_' num2str(length(output)) '.mat'];  % 构建文件名
save(filename, 'output','BER');  % 保存编码后的比特流

