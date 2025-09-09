clear; close all; clc;

%% 读取输入数据（0/1）
inFile = '../data/ori_crf28_notpad_vector_22080520.mat';
data_struct = load(inFile);
data = int8(data_struct.array');
data = logical(data(:));              % 列向量 logical

%% 构建 3/4 码率的准循环 LDPC
% 6x24 的移位矩阵 P（-1 表示对应子块为全零矩阵）
P = [ ...
 16 17 22 24  9  3 14 -1  4  2  7 -1 26 -1  2 -1 21 -1  1  0 -1 -1 -1 -1; ...
 25 12 12  3  3 26  6 21 -1 15 22 -1 15 -1  4 -1 -1 16 -1  0  0 -1 -1 -1; ...
 25 18 26 16 22 23  9 -1  0 -1  4 -1  4 -1  8 23 11 -1 -1 -1  0  0 -1 -1; ...
  9  7  0  1 17 -1 -1  7  3 -1  3 23 -1 16 -1 -1 21 -1  0 -1 -1  0  0 -1; ...
 24  5 26  7  1 -1 -1 15 24 15 -1  8 -1 13 -1 13 -1 11 -1 -1 -1 -1  0  0; ...
  2  2 19 14 24  1 15 19 -1 21 -1  2 -1 24 -1  3 -1  2  1 -1 -1 -1 -1  0  ...
];

Z = 512;                                  % 扩展因子
H = ldpcQuasiCyclicMatrix(Z, P);          % 校验矩阵
cfgEnc = ldpcEncoderConfig(H);            % 编码配置
% cfgDec = ldpcDecoderConfig(H);            % ★ 解码配置（关键修正）

k = cfgEnc.NumInformationBits;            % 每块信息比特
n = cfgEnc.BlockLength;                   % 每块码长
rate = k/n;
fprintf('LDPC: k = %d, n = %d, rate = %.4f\n', k, n, rate); % 约 0.75

%% 尾部零填充到 k 的整数倍
Nin = numel(data);
numBlocks = ceil(Nin / k);
padLen = numBlocks * k - Nin;
dataPadded = [data; false(padLen,1)];

%% 分块编码
dataBlocks = reshape(dataPadded, k, numBlocks);
coded = false(n, numBlocks);
for b = 1:numBlocks
    coded(:,b) = ldpcEncode(dataBlocks(:,b), cfgEnc);
end
coded = coded(:);

filename = ['../data/ori_crf28_ldpc_encoded_vector_' num2str(length(coded)) '.mat'];  % 构建文件名
save(filename, 'coded','P','Z','k','n','Nin','padLen');  % 保存编码后的比特流

