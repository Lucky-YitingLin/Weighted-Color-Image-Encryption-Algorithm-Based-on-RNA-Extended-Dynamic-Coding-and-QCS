function Out=bit_invert(input_matrix,input_seq,input_M,input_N)

input_matrix=reshape(input_matrix,1,input_M*input_N*12);

for i=1:input_M*input_N*12
    if input_seq(i)
        Out_vector(i)=input_matrix(i);
    else
        Out_vector(i)=1-input_matrix(i);
    end
end
for i=1:12
    Out(:,:,i)=reshape(Out_vector((i-1)*input_M*input_N+1:i*input_M*input_N),input_M,input_N);
end


