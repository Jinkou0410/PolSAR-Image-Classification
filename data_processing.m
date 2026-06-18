% 数据处理，生成data
clc
clear all
close all

% 加载数据
load T;
load label;
load  Alldata.mat;

load P.mat;
T = C;
[height,width] = size(T);
feature_num = 15;

Alldata = reshape(ALLData,height,width,6);

% freeman 分解
[Ps,Pv,Pd] = Freeman(T);

% cloude 分解
H = zeros(height,width);
alpha = zeros(height,width);
A = zeros(height,width);
for ii = 1 : height
    for jj = 1 : width
        [H(ii,jj),alpha(ii,jj),A(ii,jj)] = Cloude(T{ii,jj});
    end
end



% 总数据处理
data = zeros(height,width,feature_num);
data(:,:,1) = Ps;
data(:,:,2) = Pv;
data(:,:,3) = Pd;
data(:,:,4) = H;
data(:,:,5) = alpha;
data(:,:,6) = A;
data(:,:,7) = P(:,:,1);
data(:,:,8) = P(:,:,2);
data(:,:,9) = P(:,:,3);
data(:,:,10) = Alldata(:,:,1);
data(:,:,11) = Alldata(:,:,2);
data(:,:,12) = Alldata(:,:,3);
data(:,:,13) = Alldata(:,:,4);
data(:,:,14) = Alldata(:,:,5);
data(:,:,15) = Alldata(:,:,6);
data = reshape(data,height*width,feature_num);

% 白化
C = cov(data);
M = mean(data);
[V,D] = eig(C);
P = V * diag(sqrt(1./(diag(D)))) * V';
data = (bsxfun(@minus, data, M) * P);
% data = real(data)

save("data.mat","data");