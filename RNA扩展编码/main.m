clc;clear;close all;

%读取图像
image_read = imread('./misc/4.2.07.tiff');

%显示图像
figure(1)
imshow(uint8(image_read));

%*******************数据预处理*******************%

%%
% [M,N,K]=size(image_read);
% m=floor(2*M/3);n=floor(2*N/3);
% image_read(m,n,1:3)=image_read(m,n,1:3)+1;
%%

%将像素值作为哈希函数的输入，得到输出值
hash_num=hash(image_read,'SHA-256');

%将十六进制转化为十进制数
num = char2dec(hash_num);

%**********************加密*********************%
C = encryption(image_read,num);

%显示加密图像
figure(2)
imshow(uint8(C));

%
% imwrite(uint8(C),'CC/4.2.07.png')
%

%%
%  C=imnoise(C,'salt & pepper',0.03);
 %imwrite(uint8(C),'jiaoyan/0.005C.png');
%%

%%
%  C(1:128,1:128,1:3)=0;
%  figure(4)
%  imshow(uint8(C));
%%

%**********************解密*********************%
dec_P=decryption(C,num);

%显示解密后的图像
figure(3)
imshow(uint8(dec_P));

%
image_read = imread('./misc/4.2.07.tiff');
%%

NPCR_UACI_BACI(image_read(:,:,1),C(:,:,1));
NPCR_UACI_BACI(image_read(:,:,2),C(:,:,2));
NPCR_UACI_BACI(image_read(:,:,3),C(:,:,3));



