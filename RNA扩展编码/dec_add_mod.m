function [Out_high,Out_low] = dec_add_mod(input_high_matrix,input_low_matrix,input_seq,input_M,input_N)

L=length(input_seq);
seq_1=input_seq(1:L/2);
seq_2=input_seq(L/2+1:L);

input_high_matrix=reshape(input_high_matrix,1,L/2);
input_low_matrix=reshape(input_low_matrix,1,L/2);

low_vector(L/2)=mod(2*16+input_low_matrix(1)-input_high_matrix(1)-seq_2(1),16);
for i=1:L/2-1
    low_vector(i)=mod(2*16+input_low_matrix(i+1)-input_high_matrix(i+1)-seq_2(i+1),16);
end
high_vector(L/2)=mod(2*16+input_high_matrix(1)-low_vector(1)-seq_1(1),16);
for i=1:L/2-1
    high_vector(i)=mod(2*16+input_high_matrix(i+1)-low_vector(i+1)-seq_1(i+1),16);
end

Out_high(:,:,1)=reshape(high_vector(1:L/6),input_M,input_N);
Out_high(:,:,2)=reshape(high_vector(L/6+1:L/3),input_M,input_N);
Out_high(:,:,3)=reshape(high_vector(L/3+1:L/2),input_M,input_N);

Out_low(:,:,1)=reshape(low_vector(1:L/6),input_M,input_N);
Out_low(:,:,2)=reshape(low_vector(L/6+1:L/3),input_M,input_N);
Out_low(:,:,3)=reshape(low_vector(L/3+1:L/2),input_M,input_N);

end