% 加载txt预测label文件，并处理成label图像
clc
clear all
load T;
load label;
T=C;
[height,width] = size(T);

RR=load('D:/project/pycharm/mape/mape_fft/mape_Flevoland/mape2_10/mape1/data/predicted_label_1.txt');
rr = RR +1;


ff = 1;
class = zeros(height,width);
for i = 1:height
    for j = 1:width
        if(label(i,j))
            class(i,j) = rr(ff);
            ff = ff+1;
        end
    end
end

color = [255,0,0;255,128,0;171,138,80;255,255,0;183,0,255;191,191,255;90,11,255;191,255,191;0,252,255;128,0,0;255,182,229;0,255,0;0,131,74;0,0,255;255,217,157;0,0,0]/255;

RGB = zeros(height,width,3);
for ii = 1 : height
    for jj = 1 : width
        switch class(ii,jj)
            case 1
                RGB(ii,jj,:) = color(1,:)';
            case 2
                RGB(ii,jj,:) = color(2,:)';
            case 3
                RGB(ii,jj,:) = color(3,:)';
            case 4
                RGB(ii,jj,:) = color(4,:)';
            case 5
                RGB(ii,jj,:) = color(5,:)';
            case 6
                RGB(ii,jj,:) = color(6,:)';
            case 7
                RGB(ii,jj,:) = color(7,:)';
            case 8
                RGB(ii,jj,:) = color(8,:)';
            case 9
                RGB(ii,jj,:) = color(9,:)';
            case 10
                RGB(ii,jj,:) = color(10,:)';
            case 11
                RGB(ii,jj,:) = color(11,:)';
            case 12
                RGB(ii,jj,:) = color(12,:)';
            case 13
                RGB(ii,jj,:) = color(13,:)';
            case 14
                RGB(ii,jj,:) = color(14,:)';
            case 15
                RGB(ii,jj,:) = color(15,:)';
            case 0
                RGB(ii,jj,:) = color(16,:)';
        end
    end
end
figure(1),imshow(RGB)

for ii = 1 : height
    for jj = 1 : width
        switch label(ii,jj)
            case 1
                RGB(ii,jj,:) = color(1,:)';
            case 2
                RGB(ii,jj,:) = color(2,:)';
            case 3
                RGB(ii,jj,:) = color(3,:)';
            case 4
                RGB(ii,jj,:) = color(4,:)';
            case 5
                RGB(ii,jj,:) = color(5,:)';
            case 6
                RGB(ii,jj,:) = color(6,:)';
            case 7
                RGB(ii,jj,:) = color(7,:)';
            case 8
                RGB(ii,jj,:) = color(8,:)';
            case 9
                RGB(ii,jj,:) = color(9,:)';
            case 10
                RGB(ii,jj,:) = color(10,:)';
            case 11
                RGB(ii,jj,:) = color(11,:)';
            case 12
                RGB(ii,jj,:) = color(12,:)';
            case 13
                RGB(ii,jj,:) = color(13,:)';
            case 14
                RGB(ii,jj,:) = color(14,:)';
            case 15
                RGB(ii,jj,:) = color(15,:)';
            case 0
                RGB(ii,jj,:) = color(16,:)';
        end
    end
end

figure(2),imshow(RGB)
save class class;
