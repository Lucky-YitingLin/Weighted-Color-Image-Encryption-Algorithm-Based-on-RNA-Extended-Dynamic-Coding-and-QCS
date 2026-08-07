function Out = RNA(input_matrix,input_M,input_N,input_x,input_y,input_z,input_r,input_B)

%将3位二进制数合成一个八进制数
for i = 1:input_M
    for j = 1:input_N
        for k = 1:4
            code_compound(i,j,k) = input_matrix(i,j,3*k)*4+input_matrix(i,j,3*k-1)*2+input_matrix(i,j,3*k-2);
        end
    end
end

%生成384种编码方式
V = [0 1 2 3 4 5 6 7];
P = perms(V)';
num = 0;
L = length(P);
for i = 1:L
    if (P(1,i)+P(8,i) == 7)&&(P(2,i)+P(7,i) == 7)&&(P(3,i)+P(6,i) == 7)&&(P(4,i)+P(5,i) == 7)
        num = num+1;
        D(:,num) = P(:,i);
    end
end

%对矩阵进行RNA扩展编码
seq=Quantum_Logistic(input_x(2),input_y(2),input_z(2),input_M*input_N*4*2,input_r(2),input_B(2));
seq_real_num=floor(mod(seq*10^10,384))+1;
char_num=0;
for k=1:4
    for i=1:input_M
        for j=1:input_N 
            char_num=char_num+1;
            switch code_compound(i,j,k)
                case D(1,seq_real_num(char_num))
                    matrix_char(i,j,k)='A';
                case D(2,seq_real_num(char_num))
                    matrix_char(i,j,k)='C';
                case D(3,seq_real_num(char_num))
                    matrix_char(i,j,k)='M';
                case D(4,seq_real_num(char_num))
                    matrix_char(i,j,k)='S';
                case D(5,seq_real_num(char_num))
                    matrix_char(i,j,k)='N';
                case D(6,seq_real_num(char_num))
                    matrix_char(i,j,k)='W';
                case D(7,seq_real_num(char_num))
                    matrix_char(i,j,k)='G';
                case D(8,seq_real_num(char_num))
                    matrix_char(i,j,k)='U';
            end
        end
    end
end
t=seq_real_num(1:input_M*input_N*4);
q=seq_real_num(input_M*input_N*4+1:input_M*input_N*4*2);

%产生一个二维矩阵进行编码，用于扩散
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

%将序列形成的二维矩阵与待扩散矩阵的第一层进行运算
seq=Quantum_Logistic(input_x(1),input_y(1),input_z(1),input_M*input_N*4,input_r(1),input_B(1));
seq_real_num=floor(mod(seq*10^10,3));
num=0;
for i=1:input_M
    for j=1:input_N
        num=num+1;
        char_diffusion(i,j,1)=RNA_operate(matrix_char(i,j,1),seq_char(i,j),seq_real_num(num));
    end
end

%待扩散矩阵与扩散后的矩阵进行迭代扩散得到下一层矩阵
for k=2:4
    for i=1:input_M
        for j=1:input_N
            num=num+1;            
            char_diffusion(i,j,k)=RNA_operate(char_diffusion(i,j,k-1),matrix_char(i,j,k),seq_real_num(num));
        end
    end
end

%移位
for k=1:4
    for i=1:input_M
        
        if i==1
            p_shift=char_diffusion(input_M,input_N,k);
            n_shift=t(input_N*input_M*k);
        else
            p_shift=char_diffusion(i-1,input_N,k);
            n_shift=t(input_N*(i-1)+(k-1)*input_M*input_N);
        end

        switch p_shift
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

        if i~=1
            row_move(1:num)=char_diffusion(i,(input_N-num+1):input_N,k);
            row_move(num+1:input_N)=char_diffusion(i,1:input_N-num,k);
            char_diffusion(i,:,k)=row_move;
        else
            row_move(1:num)=char_diffusion(1,(input_N-num+1):input_N,k);
            row_move(num+1:input_N)=char_diffusion(1,1:input_N-num,k);
            char_diffusion(1,:,k)=row_move;
        end

    end
end

char_shift=char_diffusion;

%RNA扩展解码
char_num=0;
for k=1:4
    for i=1:input_M
        for j=1:input_N

            char_num=char_num+1;
            switch char_shift(i,j,k)
                case 'A'
                    Out_1(i,j,k)=D(1,q(char_num));
                case 'C'
                    Out_1(i,j,k)=D(2,q(char_num));
                case 'M'
                    Out_1(i,j,k)=D(3,q(char_num));
                case 'S'
                    Out_1(i,j,k)=D(4,q(char_num));
                case 'N'
                    Out_1(i,j,k)=D(5,q(char_num));
                case 'W'
                    Out_1(i,j,k)=D(6,q(char_num));
                case 'G'
                    Out_1(i,j,k)=D(7,q(char_num));
                case 'U'
                    Out_1(i,j,k)=D(8,q(char_num));
            end

        end
    end
end

%将八进制数转化为二进制数
for i=1:input_M
    for j=1:input_N
        for k=1:4
            Out(i,j,k*3-2)=bitget(Out_1(i,j,k),1);
            Out(i,j,k*3-1)=bitget(Out_1(i,j,k),2);
            Out(i,j,k*3)=bitget(Out_1(i,j,k),3);
        end
    end
end

end