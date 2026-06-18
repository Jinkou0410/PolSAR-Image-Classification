% 提取测试数据和标签
clear all
clc
tic

load T;
load data;
load label;
T = C;
[height,width] = size(T);
data = reshape(data,height,width,18);
tt=5;
padn=tt;
num = (tt*2+1)*(tt*2+1);
aa=padarray(data,[padn,padn],'symmetric');
% am=padarray(T,[padn,padn],'symmetric');
ff =1;
for i=tt+1:tt+height
    for j=tt+1:tt+width
        if label(i-tt,j-tt)
            for k = 1:18
                c=aa((i-tt):(i+tt),(j-tt):(j+tt),k);
                d=reshape(c,(tt*2+1)*(tt*2+1),1);
                G(k,ff,:) = d;                  
            end
            r_label_test(ff)=label(i-tt,j-tt);
            ff=ff+1;
        end
    end
end

save G G;

Test = r_label_test - 1;
save Test Test;

toc