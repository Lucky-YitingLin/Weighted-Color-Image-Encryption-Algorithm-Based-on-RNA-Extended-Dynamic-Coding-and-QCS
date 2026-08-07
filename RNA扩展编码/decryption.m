function Out = decryption(C,num)

%图像尺寸检测
[M,N,K] = size(C);

%对特征值进行分配，生成初始值和控制参数
[x,y,z,r,B] = feature_assign(num);

%像素值分割
C_pixel_high = bitand(C,240)/16;
C_pixel_low = bitand(C,15);

%高四比特和低四比特相加取模
seq = Quantum_Logistic(x(8),y(8),z(8),M*N*K*2,r(8),B(8));
seq_real = floor(mod(seq*10^10,16));
[C_high_operate,C_low_operate] = dec_add_mod(C_pixel_high,C_pixel_low,seq_real,M,N);

%低四位比特值异或
seq = Quantum_Logistic(x(7),y(7),z(7),M*N*K,r(7),B(7));
seq_real = floor(mod(seq*10^10,16));
C_low_bitxor = dec_bitxor(C_low_operate,seq_real,M,N);

%像素值合成
C_compound = C_high_operate*16+C_low_bitxor;

%比特分层
C_layer(:,:,1:8) = bit_layer(C_compound(:,:,1),M,N);
C_layer(:,:,9:16) = bit_layer(C_compound(:,:,2),M,N);
C_layer(:,:,17:24) = bit_layer(C_compound(:,:,3),M,N);

%将高四比特和低四比特分开
C_high_4bit(:,:,1:4) = C_layer(:,:,5:8);
C_high_4bit(:,:,5:8) = C_layer(:,:,13:16);
C_high_4bit(:,:,9:12) = C_layer(:,:,21:24);

C_low_4bit(:,:,1:4) = C_layer(:,:,1:4);
C_low_4bit(:,:,5:8) = C_layer(:,:,9:12);
C_low_4bit(:,:,9:12) = C_layer(:,:,17:20);

%RNA扩展编码
C_code = dec_RNA(C_high_4bit,M,N,x(4:6),y(4:6),z(4:6),r(4:6),B(4:6));

%比特值取反
seq = Quantum_Logistic(x(3),y(3),z(3),M*N*12,r(3),B(3));
seq_real = floor(mod(seq*10^10,2));
C_invert = bit_invert(C_code,seq_real,M,N);

%x轴、y轴、z轴方向上旋转
seq = Quantum_Logistic(x(2),y(2),z(2),M*N*12/4/4/4*3,r(2),B(2));
seq_real = floor(mod(seq*10^10,4));
C_rotate = dec_block_rotate(C_invert,seq_real,M,N);

%置换
seq = Quantum_Logistic(x(1),y(1),z(1),M*N*12/4/4/4,r(1),B(1));
seq_real = floor(mod(seq*10^10,M*N*12/4/4/4))+1;
C_permutation = dec_block_permutation(C_rotate,seq_real,M,N);

%比特合成
dec_high = bit_compound(C_permutation,M,N);
dec_low = bit_compound(C_low_4bit,M,N);

Out = uint8(dec_high)*16+uint8(dec_low);
end