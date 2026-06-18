%% Freeman 函数参考某极化sar处理软件（c++开发）
%  Author:Huiming Xie.
%  Date:  2013-09-01.
%  Date:  2013-09-02.使用ESAR数据的时候出现问题，在前面加上ALP=0,BET=0
%  Data:  2013-09-17 由于之前的速度太慢，对其进行优化
%  ------------------------------------------------------------------------
function [Ps,Pv,Pd]=Freeman(C)
[height,width] = size(C);
Ps = zeros(height,width);
Pv = zeros(height,width);
Pd = zeros(height,width);

for ii = 1 : height
    for jj = 1 : width
        if  (ii == 1) && (jj == 1)
            SpanMax = C{ii,jj}(1,1) + C{ii,jj}(2,2) + C{ii,jj}(3,3);
            SpanMin = SpanMax;
        else
            Span = C{ii,jj}(1,1) + C{ii,jj}(2,2) + C{ii,jj}(3,3);
            if Span > SpanMax,
                SpanMax = Span;
            end
            if Span < SpanMin,
                SpanMin = Span;
            end
        end        
    end
end
if SpanMin < eps
    SpanMin = eps;
end

for ii = 1 : height
    for jj = 1 :width
        ALP = 0; %% 2013-09-02加
        BET = 0;
        CC22 = C{ii,jj}(2,2);
        CC13_im = imag(C{ii,jj}(1,3));
        fv = 3 * CC22 / 2;
        CC11 = C{ii,jj}(1,1) - fv;
        CC33 = C{ii,jj}(3,3) - fv;
        CC13_re = real(C{ii,jj}(1,3)) - fv / 3;
        if (CC11 <= eps) || (CC33 <= eps)
            fv = 3 * (CC11 + CC22 + CC33 + 2 *fv) /8 ;
            fd = 0;
            fs = 0;
        else
            if ((CC13_re * CC13_re + CC13_im * CC13_im) > CC11 * CC33)
                rtemp = CC13_re * CC13_re + CC13_im * CC13_im;
                CC13_re = CC13_re * sqrt(CC11 * CC33 / rtemp);
                CC13_im = CC13_im * sqrt(CC11 * CC33 / rtemp);
            end
            if (CC13_re >= 0)
                ALP = -1;
                fd = (CC11 * CC33 - CC13_re * CC13_re - CC13_im * CC13_im) / (CC11 + CC33 + 2 * CC13_re);
                fs = CC33 - fd;
                BET = sqrt((fd + CC13_re) * (fd + CC13_re) + CC13_im * CC13_im) / fs;
            end
            if (CC13_re < 0)
                BET = 1;
                fs = (CC11 * CC33 - CC13_re * CC13_re - CC13_im * CC13_im) / (CC11 + CC33 - 2 * CC13_re);
                fd = CC33 - fs;
                ALP = sqrt((fs - CC13_re) * (fs - CC13_re) + CC13_im * CC13_im) / fd;
            end
        end
        pv = 8 / 3 * fv;
        pd = fd *(1 + ALP^2);
        ps = fs *(1 + BET^2);
        Pv(ii,jj) = max(min(pv,SpanMax),SpanMin);
        Pd(ii,jj) = max(min(pd,SpanMax),SpanMin);
        Ps(ii,jj) = max(min(ps,SpanMax),SpanMin);
    end
end
 %% 2013-09-17改
n = zeros(3,1);
P = cell(3,1);
[Pmax,label]= max([Pd(:),Pv(:),Ps(:)]');
for i = 1 : 3
    a = find(label == i);
    n(i) = size(a,2);
    P{i,1} = Pmax(a);
    for j = 1 : n(i)
        C_Data{i,j} = C{a(j)};
    end
end
label = reshape(label,height,width);


