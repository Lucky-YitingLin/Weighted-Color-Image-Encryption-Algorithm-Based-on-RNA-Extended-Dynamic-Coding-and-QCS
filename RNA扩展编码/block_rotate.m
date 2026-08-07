function Out=block_rotate(input_matrix,input_seq,input_M,input_N)

num=0;

%绕x轴旋转
for k=1:4:12
    for i=1:4:input_M
        for j=1:4:input_N
            num=num+1;
            if input_seq(num)~=0
                matrix_rotate_1=input_matrix(i:i+3,j:j+3,k:k+3);
                for t=1:input_seq(num)
                    for h=1:4
                        matrix_rotate_2(h,:,:)=rot90(matrix_rotate_1(:,:,h),3);
                    end
                    matrix_rotate_1=matrix_rotate_2;
                end
                Out(i:i+3,j:j+3,k:k+3)=matrix_rotate_2;
            else
                Out(i:i+3,j:j+3,k:k+3)=input_matrix(i:i+3,j:j+3,k:k+3);
            end
        end
    end
end

%绕y轴旋转
input_matrix=Out;
for k=1:4:12
    for i=1:4:input_M
        for j=1:4:input_N
            num=num+1;
            if input_seq(num)~=0
                matrix_rotate_1=input_matrix(i:i+3,j:j+3,k:k+3);
                for t=1:input_seq(num)
                    for h=1:4
                        matrix_rotate_2(:,h,:)=fliplr(matrix_rotate_1(:,:,h));
                    end
                    matrix_rotate_1=matrix_rotate_2;
                end
                Out(i:i+3,j:j+3,k:k+3)=matrix_rotate_2;
            else
                Out(i:i+3,j:j+3,k:k+3)=input_matrix(i:i+3,j:j+3,k:k+3);
            end
        end
    end
end

%绕z轴旋转
input_matrix=Out;
for k=1:4:12
    for i=1:4:input_M
        for j=1:4:input_N
            num=num+1;
            if input_seq(num)~=0
                matrix_rotate_1=input_matrix(i:i+3,j:j+3,k:k+3);
                for t=1:input_seq(num)
                    for h=1:4
                        matrix_rotate_2(:,:,h)=rot90(matrix_rotate_1(:,:,h));
                    end
                    matrix_rotate_1=matrix_rotate_2;
                end
                Out(i:i+3,j:j+3,k:k+3)=matrix_rotate_2;
            else
                 Out(i:i+3,j:j+3,k:k+3)=input_matrix(i:i+3,j:j+3,k:k+3);
            end
        end
    end
end

end