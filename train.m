% 提取训练数据及标签
clear all
clc
tic

load T;
load data;
load label;
load final_label_T;
T=C;
[height,width]=size(T);
feature_num = 21;

tt=5;
padn=tt;
num = (tt*2+1)*(tt*2+1);
data = reshape(data,height,width,feature_num);
aa=padarray(data,[padn,padn],'symmetric');
% am=padarray(T,[padn,padn],'symmetric');
ff=1;
for i=tt+1:tt+height
    for j=tt+1:tt+width
        if final_label_T(i-tt,j-tt)
            for k = 1:feature_num
                c=aa((i-tt):(i+tt),(j-tt):(j+tt),k);
                d=reshape(c,(tt*2+1)*(tt*2+1),1);
                R(k,ff,:) = d;
            end
            r_label_train(ff)=final_label_T(i-tt,j-tt);
            ff=ff+1;
        end
    end
end

save R R;

Train = r_label_train - 1;
save Train Train;

toc