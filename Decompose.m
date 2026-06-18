function [T11_re,T12_re,T12_im,T13_re,T13_im,T22_re,T23_re,T23_im,T33_re] = Decompose(T)

[height,width] = size(T);

T11_re = zeros(height,width);
T12_re = zeros(height,width);
T12_im = zeros(height,width);
T13_re = zeros(height,width);
T13_im = zeros(height,width);
T22_re = zeros(height,width);
T23_re = zeros(height,width);
T23_im = zeros(height,width);
T33_re = zeros(height,width);

for ii = 1 : height
    for jj = 1 : width
        T11_re(ii,jj) = real(T{ii,jj}(1,1));
        T12_re(ii,jj) = real(T{ii,jj}(1,2));
        T12_im(ii,jj) = imag(T{ii,jj}(1,2));
        T13_re(ii,jj) = real(T{ii,jj}(1,3));
        T13_im(ii,jj) = imag(T{ii,jj}(1,3));
        T22_re(ii,jj) = real(T{ii,jj}(2,2));
        T23_re(ii,jj) = real(T{ii,jj}(2,3));
        T23_im(ii,jj) = imag(T{ii,jj}(2,3));
        T33_re(ii,jj) = real(T{ii,jj}(3,3));
        
    end
end



% T_All = zeros(height,width,9);
% T_All(:,:,1) = T11;
% T_All(:,:,2) = T22;
% T_All(:,:,3) = T33;
% T_All(:,:,4) = T44;
% T_All(:,:,5) = T55;
% T_All(:,:,6) = T66;
% T_All(:,:,7) = T77;
% T_All(:,:,8) = T88;
% T_All(:,:,9) = T99;

