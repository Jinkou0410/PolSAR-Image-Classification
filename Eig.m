% Eig 特征值分解
function [lamda1,lamda2,lamda3] = Eig(T)
[height,width] = size(T);
lamda1 = zeros(height,width);
lamda2 = zeros(height,width);
lamda3 = zeros(height,width);
for ii = 1 : height
    for jj = 1 : width
        [v,d] = eig(T{ii,jj});
        lamda = diag(d);
        for j = 1 : 3
            if lamda(j) < 0
               lamda(j) = 0;
            end
        end
        lamda1(ii,jj) = lamda(1);
        lamda2(ii,jj) = lamda(2);
        lamda3(ii,jj) = lamda(3);
    end
end



