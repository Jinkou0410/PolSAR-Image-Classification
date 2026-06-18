% 数据处理，生成data
clc
clear all
close all

% 加载数据
load T;
load label;
T = C;
[height,width] = size(T);
feature_num = 6;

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

% % 特征值分解 Eig
% [lamda1,lamda2,lamda3] = Eig(T);
% 
% % T矩阵数据
% [T11_re,T12_re,T12_im,T13_re,T13_im,T22_re,T23_re,T23_im,T33_re] = Decompose(T);
% 
% % fft
% hh = zeros(height,width);
% hv = zeros(height,width);
% vv = zeros(height,width);
% for ii = 1 : height
%     for jj = 1 : width
%         hh(ii,jj) = real(T{ii,jj}(1,1));
%         hv(ii,jj) = real(T{ii,jj}(2,2));
%         vv(ii,jj) = real(T{ii,jj}(3,3));
%     end
% end
% 
% window = hamming(height,'periodic')*hamming(width,'periodic')';
% windowed = hh.*window;
% hh = log(1 + abs(fftshift(fft2(windowed))));
% 
% windowed = hv.*window;
% hv = log(1 + abs(fftshift(fft2(windowed))));
% 
% windowed = vv.*window;
% vv = log(1 + abs(fftshift(fft2(windowed))));


% 总数据处理
data = zeros(height,width,feature_num);
data(:,:,1) = Ps;
data(:,:,2) = Pv;
data(:,:,3) = Pd;
data(:,:,4) = H;
data(:,:,5) = alpha;
data(:,:,6) = A;
% data(:,:,7) = lamda1;
% data(:,:,8) = lamda2;
% data(:,:,9) = lamda3;
% data(:,:,10) = T11_re;
% data(:,:,11) = T12_re;
% data(:,:,12) = T12_im;
% data(:,:,13) = T13_re;
% data(:,:,14) = T13_im;
% data(:,:,15) = T22_re;
% data(:,:,16) = T23_re;
% data(:,:,17) = T23_im;
% data(:,:,18) = T33_re;
% data(:,:,19) = hh;
% data(:,:,20) = hv;
% data(:,:,21) = vv;
data = reshape(data,height*width,feature_num);

% 白化
C = cov(data);
M = mean(data);
[V,D] = eig(C);
P = V * diag(sqrt(1./(diag(D)))) * V';
data = (bsxfun(@minus, data, M) * P);
% data = real(data);

save("Alldata.mat","data");