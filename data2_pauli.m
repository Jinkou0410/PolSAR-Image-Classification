clc
load T;
T = C;
param=1;
PolMatrix=T;
[height,width]=size(PolMatrix);
n=[1 0 1;1 0 -1;0 sqrt(2) 0];
N=(1/sqrt(2))*n;%×ª»¯¾ØÕó¡£
asq=zeros(height,width);
bsq=zeros(height,width);
csq=zeros(height,width);
if (param==0)
    for row=1:height
        for col=1:width
            TT=N*PolMatrix{row,col}*N';
            asq(row,col)=0.5*(TT(1,1));
            bsq(row,col)=0.5*(TT(2,2));
            csq(row,col)=0.5*(TT(3,3));
        end
    end
else
    for row=1:height
        for col=1:width
            asq(row,col)=0.5*PolMatrix{row,col}(1,1);
            bsq(row,col)=0.5*PolMatrix{row,col}(2,2);
            csq(row,col)=0.5*PolMatrix{row,col}(3,3);
        end
    end
end
%load ScatterFb
P=zeros(height,width,3);

for ii = 1 : height
    for jj = 1 :width
        P(ii,jj,1)=asq(ii,jj);
        P(ii,jj,2)=bsq(ii,jj);
        P(ii,jj,3)=csq(ii,jj);
    end
end
save P P