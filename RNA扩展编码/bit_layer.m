function Out = bit_layer(input_matrix,input_M,input_N)

for i = 1:input_M
    for j = 1:input_N
        for k = 1:8
            Out(i,j,k) = bitget(input_matrix(i,j),k);
        end
    end
end

end