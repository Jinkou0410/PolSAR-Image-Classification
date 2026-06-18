% cloude 分解
function [H,alpha,A] = Cloude(T)
% H-Alpha分解
[v,d] = eig(T);
lamda = diag(d);% 相干矩阵的特征值
for j = 1 : 3
    if lamda(j) < 0
       lamda(j) = 0;
    end
end 
vector1 = v(:,1);% 分别取出三个特征向量
vector2 = v(:,2);
vector3 = v(:,3);
lamda_sum = sum(lamda); 
p = lamda / lamda_sum;
for j = 1 : 3
    if p(j) <= 0
        p(j) = eps;
    elseif p(j) > 1
        p(j) = 1;
    end
end 
H = -sum(p.*log(p) / log(3));
alph(1) = acos(abs(vector1(1)))*180/pi;
alph(2) = acos(abs(vector2(1)))*180/pi;
alph(3) = acos(abs(vector3(1)))*180/pi;
alpha = alph * p;
A = (lamda(2)-lamda(3))/(lamda(2)+lamda(3));


