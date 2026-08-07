clc;clear;close all;

%读取图像
image_read = imread('./misc/4.2.07.tiff');

%显示图像
figure(1)
imshow(uint8(image_read));

%将像素值作为哈希函数的输入，得到输出值
hash_num=hash(image_read,'SHA-256');

%将十六进制转化为十进制数
num = char2dec(hash_num);

%加密
C = encryption(image_read,num);

%显示加密图像
figure(2)
imshow(uint8(C));