function Out = dec_RNA(input_matrix,input_M,input_N,input_x,input_y,input_z,input_r,input_B)

%将3位二进制数转化为1位八进制数
for i=1:input_M
    for j=1:input_N
        for k=1:4
            matrix(i,j,k)=input_matrix(i,j,3*k)*4+input_matrix(i,j,3*k-1)*2+input_matrix(i,j,3*k-2);
        end
    end
end

%产生384种编码方式
V=[0 1 2 3 4 5 6 7];
P=perms(V)';
num=0;
L=length(P);
for i=1:L
    if (P(1,i)+P(8,i)==7)&&(P(2,i)+P(7,i)==7)&&(P(3,i)+P(6,i)==7)&&(P(4,i)+P(5,i)==7)
        num=num+1;
        D(:,num)=P(:,i);
    end
end

%产生一个序列确定每一个八进制数的编码方式
seq=Quantum_Logistic(input_x(2),input_y(2),input_z(2),input_M*input_N*4*2,input_r(2),input_B(2));
seq_real_num=floor(mod(seq*10^10,384))+1;
t=seq_real_num(1:input_M*input_N*4);
q=seq_real_num(input_M*input_N*4+1:input_M*input_N*4*2);

%编码
char_num=0;
for k=1:4
    for i=1:input_M
        for j=1:input_N 
            char_num=char_num+1;
            switch matrix(i,j,k)
                case D(1,q(char_num))
                    matrix_char(i,j,k)='A';
                case D(2,q(char_num))
                    matrix_char(i,j,k)='C';
                case D(3,q(char_num))
                    matrix_char(i,j,k)='M';
                case D(4,q(char_num))
                    matrix_char(i,j,k)='S';
                case D(5,q(char_num))
                    matrix_char(i,j,k)='N';
                case D(6,q(char_num))
                    matrix_char(i,j,k)='W';
                case D(7,q(char_num))
                    matrix_char(i,j,k)='G';
                case D(8,q(char_num))
                    matrix_char(i,j,k)='U';
            end
        end
    end
end

%移位
for k=1:4
    
    for i=input_M-1:-1:1
        shift_char1=matrix_char(i,input_N,k);
        n_shift=t(input_N*i+(k-1)*input_M*input_N);
        switch shift_char1
                case 'A'
                    num=D(1,n_shift);
                case 'C'
                    num=D(2,n_shift);
                case 'M'
                    num=D(3,n_shift);
                case 'S'
                    num=D(4,n_shift);
                case 'N'
                    num=D(5,n_shift);
                case 'W'
                    num=D(6,n_shift);
                case 'G'
                    num=D(7,n_shift);
                case 'U'
                    num=D(8,n_shift);
         end
      row_move(1:input_N-num)=matrix_char(i+1,(num+1):input_N,k);
      row_move((input_N-num+1):input_N)=matrix_char(i+1,1:num,k);
      matrix_char(i+1,:,k)=row_move;                
    end
    shift_char2=matrix_char(input_M,input_N,k);
    n_shift=t(input_N*input_M*k);
    switch shift_char2
                case 'A'
                    num=D(1,n_shift);
                case 'C'
                    num=D(2,n_shift);
                case 'M'
                    num=D(3,n_shift);
                case 'S'
                    num=D(4,n_shift);
                case 'N'
                    num=D(5,n_shift);
                case 'W'
                    num=D(6,n_shift);
                case 'G'
                    num=D(7,n_shift);
                case 'U'
                    num=D(8,n_shift);
    end
    row_move(1:input_N-num)=matrix_char(1,(num+1):input_N,k);
    row_move((input_N-num+1):input_N)=matrix_char(1,1:num,k);
    matrix_char(1,:,k)=row_move;
end


%产生一个用于扩散的矩阵，进行编码
seq=Quantum_Logistic(input_x(3),input_y(3),input_z(3),input_M*input_N,input_r(3),input_B(3));
seq_real_num=floor(mod(seq*10^10,8));
seq_real_num=reshape(seq_real_num,input_M,input_N);
num=0;
for i=1:input_M
    for j=1:input_N
        num=num+1;
        switch seq_real_num(i,j)
            case D(1,t(num))
                seq_char(i,j)='A';
            case D(2,t(num))
                seq_char(i,j)='C';
            case D(3,t(num))
                seq_char(i,j)='M';
            case D(4,t(num))
                seq_char(i,j)='S';
            case D(5,t(num))
                seq_char(i,j)='N';
            case D(6,t(num))
                seq_char(i,j)='W';
            case D(7,t(num))
                seq_char(i,j)='G';
            case D(8,t(num))
                seq_char(i,j)='U';
        end
    end
end

%扩散
seq=Quantum_Logistic(input_x(1),input_y(1),input_z(1),input_M*input_N*4,input_r(1),input_B(1));
seq_real_num=floor(mod(seq*10^10,3));
seq_real_num=uint8(seq_real_num);
num=length(seq_real_num)+1;
for k=4:-1:2
    for i=input_M:-1:1
        for j=input_N:-1:1
            num=num-1;
            if seq_real_num(num)==0
                seq_real_num(num)=1-seq_real_num(num);
            elseif seq_real_num(num)==1
                seq_real_num(num)=1-seq_real_num(num);
            end
            char_diffusion(i,j,k)=RNA_operate(matrix_char(i,j,k-1),matrix_char(i,j,k),seq_real_num(num));
        end
    end
end
for i=input_M:-1:1
    for j=input_N:-1:1
        num=num-1;
        if seq_real_num(num)==0
                seq_real_num(num)=1-seq_real_num(num);
            elseif seq_real_num(num)==1
                seq_real_num(num)=1-seq_real_num(num);
        end
        char_diffusion(i,j,1)=RNA_operate(matrix_char(i,j,1),seq_char(i,j),seq_real_num(num));
    end
end

%解码
char_num=0;
for k=1:4
    for i=1:input_M
        for j=1:input_N 
            char_num=char_num+1;
            switch char_diffusion(i,j,k)
                case 'A'
                    Out_1(i,j,k)=D(1,t(char_num));
                case 'C'
                    Out_1(i,j,k)=D(2,t(char_num));
                case 'M'
                    Out_1(i,j,k)=D(3,t(char_num));
                case 'S'
                    Out_1(i,j,k)=D(4,t(char_num));
                case 'N'
                    Out_1(i,j,k)=D(5,t(char_num));
                case 'W'
                    Out_1(i,j,k)=D(6,t(char_num));
                case 'G'
                    Out_1(i,j,k)=D(7,t(char_num));
                case 'U'
                    Out_1(i,j,k)=D(8,t(char_num));
            end
        end
    end
end

%将1个八进制转化为3个二进制数
for i=1:4
        Out(:,:,i*3-2)=bitget(Out_1(:,:,i),1);
        Out(:,:,i*3-1)=bitget(Out_1(:,:,i),2);
        Out(:,:,i*3)=bitget(Out_1(:,:,i),3);
     end   

end