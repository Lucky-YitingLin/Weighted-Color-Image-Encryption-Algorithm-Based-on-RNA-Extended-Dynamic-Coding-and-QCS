function Out = encryption(image_read,num)

%图像尺寸检测
[M,N,K] = size(image_read);

%对特征值进行分配，生成初始值和控制参数
[x,y,z,r,B] = feature_assign(num);

%比特分层
P(:,:,1:8) = bit_layer(image_read(:,:,1),M,N);
P(:,:,9:16) = bit_layer(image_read(:,:,2),M,N);
P(:,:,17:24) = bit_layer(image_read(:,:,3),M,N);

%将高4比特和低4比特分开
P_high_4bit(:,:,1:4) = P(:,:,5:8);
P_high_4bit(:,:,5:8) = P(:,:,13:16);
P_high_4bit(:,:,9:12) = P(:,:,21:24);

P_low_4bit(:,:,1:4) = P(:,:,1:4);
P_low_4bit(:,:,5:8) = P(:,:,9:12);
P_low_4bit(:,:,9:12) = P(:,:,17:20);

%置换
seq = Quantum_Logistic(x(1),y(1),z(1),M*N*12/4/4/4,r(1),B(1));
seq_real = floor(mod(seq*10^10,M*N*12/4/4/4))+1;
P_permutation = block_permutation(P_high_4bit,seq_real,M,N);  

%x轴、y轴、z轴三个方向旋转
seq = Quantum_Logistic(x(2),y(2),z(2),M*N*12/4/4/4*3,r(2),B(2));
seq_real = floor(mod(seq*10^10,4));
P_rotate = block_rotate(P_permutation,seq_real,M,N);

%比特值取反
seq = Quantum_Logistic(x(3),y(3),z(3),M*N*12,r(3),B(3));
seq_real = floor(mod(seq*10^10,2));
P_invert = bit_invert(P_rotate,seq_real,M,N);

%RNA扩展编码
P_invert = RNA(P_invert,M,N,x(4:6),y(4:6),z(4:6),r(4:6),B(4:6));

%高四位、低四位比特值合成
P_compound_high = bit_compound(P_invert,M,N);
P_compound_low = bit_compound(P_low_4bit,M,N);

%低四位比特值异或
seq=Quantum_Logistic(x(7),y(7),z(7),M*N*K,r(7),B(7));
seq_real=floor(mod(seq*10^10,16));
P_bitxor_low=pixel_bitxor(P_compound_low,seq_real,M,N);

%高四位比特值与低四位相加取模
seq=Quantum_Logistic(x(8),y(8),z(8),M*N*K*2,r(8),B(8));
seq_real=floor(mod(seq*10^10,16));
[P_operate_high,P_operate_low]=add_mod_operate(P_compound_high,P_bitxor_low,seq_real,M,N);

%像素值合成
Out=P_operate_high*16+P_operate_low;
end