function [Out_high,Out_low] = add_mod_operate(input_high_matrix,input_low_matrix,input_seq,input_M,input_N)

input_high_matrix=reshape(input_high_matrix,1,input_M*input_N*3);
input_low_matrix=reshape(input_low_matrix,1,input_M*input_N*3);
L=length(input_seq);
seq_1=input_seq(1:L/2);
seq_2=input_seq(L/2+1:L);

Out_high_vector(1)=mod(uint8(input_high_matrix(input_M*input_N*3))+uint8(input_low_matrix(1))+uint8(seq_1(1)),16);
for i=2:input_M*input_N*3
    Out_high_vector(i)=mod(uint8(input_high_matrix(i-1))+uint8(input_low_matrix(i))+uint8(seq_1(i)),16);
end
Out_low_vector(1)=mod(uint8(input_low_matrix(input_M*input_N*3))+uint8(Out_high_vector(1))+uint8(seq_2(1)),16);
for i=2:input_M*input_N*3
    Out_low_vector(i)=mod(uint8(input_low_matrix(i-1))+uint8(Out_high_vector(i))+uint8(seq_2(i)),16);
end

Out_high(:,:,1)=reshape(Out_high_vector(1:L/6),input_M,input_N);
Out_high(:,:,2)=reshape(Out_high_vector(L/6+1:L/3),input_M,input_N);
Out_high(:,:,3)=reshape(Out_high_vector(L/3+1:L/2),input_M,input_N);

Out_low(:,:,1)=reshape(Out_low_vector(1:L/6),input_M,input_N);
Out_low(:,:,2)=reshape(Out_low_vector(L/6+1:L/3),input_M,input_N);
Out_low(:,:,3)=reshape(Out_low_vector(L/3+1:L/2),input_M,input_N);

end