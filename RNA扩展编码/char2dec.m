function Out=char2dec(input_char)

for i=1:64
    separate_char=input_char(i);
    if separate_char=='a'
        Out(i)=10;
    elseif separate_char=='b'
        Out(i)=11;
    elseif separate_char=='c'
        Out(i)=12; 
    elseif separate_char=='d'
        Out(i)=13;
    elseif separate_char=='e'
        Out(i)=14;  
    elseif separate_char=='f'
        Out(i)=15;  
    else
        Out(i)=str2num(separate_char);
    end  
end

end