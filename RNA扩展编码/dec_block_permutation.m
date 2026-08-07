function Out=dec_block_permutation(input_matrix,input_seq,input_M,input_N)

num=0;
for k=1:4:12
    for i=1:4:input_M
        for j=1:4:input_N
            num=num+1;
            permutation_seq(1,num)=i;
            permutation_seq(2,num)=j;
            permutation_seq(3,num)=k;
%             permutation_seq(4,num)=input_seq(num);
        end
    end
end

for i=input_M*input_N*12/4/4/4:-1:1
    t=permutation_seq(1:3,i);
    permutation_seq(1:3,i)=permutation_seq(1:3,input_seq(i));
    permutation_seq(1:3,input_seq(i))=t;
end

num=length(input_seq)+1;
for k=12-3:-4:1
    for i=input_M-3:-4:1
        for j=input_N-3:-4:1
           num=num-1;
           row=permutation_seq(1,num);
           column=permutation_seq(2,num);
           floor=permutation_seq(3,num);
           Out(i:i+3,j:j+3,k:k+3)=input_matrix(row:row+3,column:column+3,floor:floor+3);
        end
    end
end

end