clc;clear;close all;

%读取密文图像
image_read = imread('./CC/4.2.05.png');

%显示图像
figure(1)
imshow(uint8(image_read));

%解密时的密钥是通过安全通道从发送端传输到接收端的，这里通过明文产生密钥作为我们从接收端获取到的密钥
image = imread('./misc/4.2.05.tiff'); %读取明文图像
hash_num=hash(image,'SHA-256');       %将像素值作为哈希函数的输入，得到输出值
num = char2dec(hash_num);             %将十六进制转化为十进制数

%解密
dec_P=decryption(image_read,num);

%显示解密后的图像
figure(2)
imshow(uint8(dec_P));