function bitxor_low = pixel_bitxor(input_low,input_seq,input_M,input_N)

L=length(input_seq);

input_low=reshape(input_low,1,input_M*input_N*3);

input_low=bitxor(input_low,uint8(input_seq));

bitxor_low(:,:,1)=reshape(input_low(1:L/3),input_M,input_N);
bitxor_low(:,:,2)=reshape(input_low(L/3+1:2*L/3),input_M,input_N);
bitxor_low(:,:,3)=reshape(input_low(2*L/3+1:L),input_M,input_N);

end