function Out = bit_compound(input_matrix,input_M,input_N)

for i = 1:input_M
    for j = 1:input_N
        for k = 1:3            
            Out(i,j,k) = input_matrix(i,j,4*k-0)*2^3+...
                         input_matrix(i,j,4*k-1)*2^2+...
                         input_matrix(i,j,4*k-2)*2^1+...
                         input_matrix(i,j,4*k-3)*2^0;
        end
    end
end

end