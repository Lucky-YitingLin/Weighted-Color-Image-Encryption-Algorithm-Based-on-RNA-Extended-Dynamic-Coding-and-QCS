function Out_low = dec_bitxor(input_low_matrix,input_seq,input_M,input_N)

L = length(input_seq);

input_low_matrix = reshape(input_low_matrix,1,L);

low_bitxor = bitxor(uint8(input_low_matrix),uint8(input_seq));

Out_low(:,:,1) = reshape(low_bitxor(1:L/3),input_M,input_N);
Out_low(:,:,2) = reshape(low_bitxor(L/3+1:2*L/3),input_M,input_N);
Out_low(:,:,3) = reshape(low_bitxor(2*L/3+1:L),input_M,input_N);

end