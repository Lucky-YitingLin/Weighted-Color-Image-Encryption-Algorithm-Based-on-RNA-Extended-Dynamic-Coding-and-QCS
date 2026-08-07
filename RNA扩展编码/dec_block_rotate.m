function Out=dec_block_rotate(input_matrix,input_seq,input_M,input_N)

num=length(input_seq);

%绕z轴旋转
num1=num/3*2;
for k=1:4:12
    for i=1:4:input_M
        for j=1:4:input_N
            num1=num1+1;
            matrix_rotate_1=input_matrix(i:i+3,j:j+3,k:k+3);
            for t=1:4-input_seq(num1)
                for h=1:4
                    matrix_rotate_2(:,:,h)=rot90(matrix_rotate_1(:,:,h));
                end
                matrix_rotate_1=matrix_rotate_2;
            end
            Out(i:i+3,j:j+3,k:k+3)=matrix_rotate_2;
        end
    end
end

%绕y轴旋转
input_matrix=Out;
num2=num/3;
for k=1:4:12
    for i=1:4:input_M
        for j=1:4:input_N
            num2=num2+1;
            matrix_rotate_1=input_matrix(i:i+3,j:j+3,k:k+3);
            for t=1:4-input_seq(num2)
                for h=1:4
                    matrix_rotate_2(:,h,:)=fliplr(matrix_rotate_1(:,:,h));
                end
                matrix_rotate_1=matrix_rotate_2;
            end
            Out(i:i+3,j:j+3,k:k+3)=matrix_rotate_2;
        end
    end
end

%绕x轴旋转
input_matrix=Out;
num3=0;
for k=1:4:12
    for i=1:4:input_M
        for j=1:4:input_N
            num3=num3+1;
            matrix_rotate_1=input_matrix(i:i+3,j:j+3,k:k+3);
            for t=1:4-input_seq(num3)
                for h=1:4
                    matrix_rotate_2(h,:,:)=rot90(matrix_rotate_1(:,:,h),3);
                end
                matrix_rotate_1=matrix_rotate_2;
            end
            Out(i:i+3,j:j+3,k:k+3)=matrix_rotate_2;
        end
    end
end


end