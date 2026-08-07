function Out = RNA_operate(num1,num2,operate)

if operate==0
    if num1==num2
        Out='N';
    elseif ((num1=='C')&&(num2=='A'))||((num1=='A')&&(num2=='C'))||((num1=='S')&&(num2=='M'))||((num1=='M')&&(num2=='S'))||...
           ((num1=='W')&&(num2=='N'))||((num1=='N')&&(num2=='W'))||((num1=='U')&&(num2=='G'))||((num1=='G')&&(num2=='U')) 
        Out='W';
    elseif ((num1=='M')&&(num2=='A'))||((num1=='S')&&(num2=='C'))||((num1=='A')&&(num2=='M'))||((num1=='C')&&(num2=='S'))||...
           ((num1=='G')&&(num2=='N'))||((num1=='U')&&(num2=='W'))||((num1=='N')&&(num2=='G'))||((num1=='W')&&(num2=='U')) 
        Out='G';
    elseif ((num1=='S')&&(num2=='A'))||((num1=='M')&&(num2=='C'))||((num1=='C')&&(num2=='M'))||((num1=='A')&&(num2=='S'))||...
           ((num1=='U')&&(num2=='N'))||((num1=='G')&&(num2=='W'))||((num1=='W')&&(num2=='G'))||((num1=='N')&&(num2=='U')) 
        Out='U';
    elseif ((num1=='N')&&(num2=='A'))||((num1=='W')&&(num2=='C'))||((num1=='G')&&(num2=='M'))||((num1=='U')&&(num2=='S'))||...
           ((num1=='A')&&(num2=='N'))||((num1=='C')&&(num2=='W'))||((num1=='M')&&(num2=='G'))||((num1=='S')&&(num2=='U')) 
        Out='A';  
    elseif ((num1=='W')&&(num2=='A'))||((num1=='N')&&(num2=='C'))||((num1=='U')&&(num2=='M'))||((num1=='G')&&(num2=='S'))||...
           ((num1=='C')&&(num2=='N'))||((num1=='A')&&(num2=='W'))||((num1=='S')&&(num2=='G'))||((num1=='M')&&(num2=='U')) 
        Out='C';      
    elseif ((num1=='G')&&(num2=='A'))||((num1=='U')&&(num2=='C'))||((num1=='N')&&(num2=='M'))||((num1=='W')&&(num2=='S'))||...
           ((num1=='M')&&(num2=='N'))||((num1=='S')&&(num2=='W'))||((num1=='A')&&(num2=='G'))||((num1=='C')&&(num2=='U')) 
        Out='M';  
    elseif ((num1=='U')&&(num2=='A'))||((num1=='G')&&(num2=='C'))||((num1=='W')&&(num2=='M'))||((num1=='N')&&(num2=='S'))||...
           ((num1=='S')&&(num2=='N'))||((num1=='M')&&(num2=='W'))||((num1=='C')&&(num2=='G'))||((num1=='A')&&(num2=='U')) 
        Out='S';  
    end
elseif operate==1
    if num1==num2
        Out='N';
    elseif ((num1=='G')&&(num2=='A'))||((num1=='U')&&(num2=='C'))||((num1=='N')&&(num2=='M'))||((num1=='W')&&(num2=='S'))||...
           ((num1=='M')&&(num2=='N'))||((num1=='S')&&(num2=='W'))||((num1=='A')&&(num2=='G'))||((num1=='C')&&(num2=='U')) 
        Out='M';
    elseif ((num1=='W')&&(num2=='A'))||((num1=='N')&&(num2=='C'))||((num1=='U')&&(num2=='M'))||((num1=='G')&&(num2=='S'))||...
           ((num1=='C')&&(num2=='N'))||((num1=='A')&&(num2=='W'))||((num1=='S')&&(num2=='G'))||((num1=='M')&&(num2=='U')) 
        Out='C';
    elseif ((num1=='N')&&(num2=='A'))||((num1=='W')&&(num2=='C'))||((num1=='G')&&(num2=='M'))||((num1=='U')&&(num2=='S'))||...
           ((num1=='A')&&(num2=='N'))||((num1=='C')&&(num2=='W'))||((num1=='M')&&(num2=='G'))||((num1=='S')&&(num2=='U')) 
        Out='A';
    elseif ((num1=='S')&&(num2=='A'))||((num1=='M')&&(num2=='C'))||((num1=='C')&&(num2=='M'))||((num1=='A')&&(num2=='S'))||...
           ((num1=='U')&&(num2=='N'))||((num1=='G')&&(num2=='W'))||((num1=='W')&&(num2=='G'))||((num1=='N')&&(num2=='U')) 
        Out='U';  
    elseif ((num1=='M')&&(num2=='A'))||((num1=='S')&&(num2=='C'))||((num1=='A')&&(num2=='M'))||((num1=='C')&&(num2=='S'))||...
           ((num1=='G')&&(num2=='N'))||((num1=='U')&&(num2=='W'))||((num1=='N')&&(num2=='G'))||((num1=='W')&&(num2=='U')) 
        Out='G';      
    elseif ((num1=='C')&&(num2=='A'))||((num1=='A')&&(num2=='C'))||((num1=='S')&&(num2=='M'))||((num1=='M')&&(num2=='S'))||...
           ((num1=='W')&&(num2=='N'))||((num1=='N')&&(num2=='W'))||((num1=='U')&&(num2=='G'))||((num1=='G')&&(num2=='U')) 
        Out='W';  
    elseif ((num1=='U')&&(num2=='A'))||((num1=='G')&&(num2=='C'))||((num1=='W')&&(num2=='M'))||((num1=='N')&&(num2=='S'))||...
           ((num1=='S')&&(num2=='N'))||((num1=='M')&&(num2=='W'))||((num1=='C')&&(num2=='G'))||((num1=='A')&&(num2=='U')) 
        Out='S';  
    end
elseif operate==2
    if num1==num2
        Out='W';
    elseif ((num1=='C')&&(num2=='A'))||((num1=='A')&&(num2=='C'))||((num1=='S')&&(num2=='M'))||((num1=='M')&&(num2=='S'))||...
           ((num1=='W')&&(num2=='N'))||((num1=='N')&&(num2=='W'))||((num1=='U')&&(num2=='G'))||((num1=='G')&&(num2=='U')) 
        Out='N';
    elseif ((num1=='M')&&(num2=='A'))||((num1=='S')&&(num2=='C'))||((num1=='A')&&(num2=='M'))||((num1=='C')&&(num2=='S'))||...
           ((num1=='G')&&(num2=='N'))||((num1=='U')&&(num2=='W'))||((num1=='N')&&(num2=='G'))||((num1=='W')&&(num2=='U')) 
        Out='U';
    elseif ((num1=='S')&&(num2=='A'))||((num1=='M')&&(num2=='C'))||((num1=='C')&&(num2=='M'))||((num1=='A')&&(num2=='S'))||...
           ((num1=='U')&&(num2=='N'))||((num1=='G')&&(num2=='W'))||((num1=='W')&&(num2=='G'))||((num1=='N')&&(num2=='U')) 
        Out='G';
    elseif ((num1=='N')&&(num2=='A'))||((num1=='W')&&(num2=='C'))||((num1=='G')&&(num2=='M'))||((num1=='U')&&(num2=='S'))||...
           ((num1=='A')&&(num2=='N'))||((num1=='C')&&(num2=='W'))||((num1=='M')&&(num2=='G'))||((num1=='S')&&(num2=='U')) 
        Out='C';  
    elseif ((num1=='W')&&(num2=='A'))||((num1=='N')&&(num2=='C'))||((num1=='U')&&(num2=='M'))||((num1=='G')&&(num2=='S'))||...
           ((num1=='C')&&(num2=='N'))||((num1=='A')&&(num2=='W'))||((num1=='S')&&(num2=='G'))||((num1=='M')&&(num2=='U')) 
        Out='A';      
    elseif ((num1=='G')&&(num2=='A'))||((num1=='U')&&(num2=='C'))||((num1=='N')&&(num2=='M'))||((num1=='W')&&(num2=='S'))||...
           ((num1=='M')&&(num2=='N'))||((num1=='S')&&(num2=='W'))||((num1=='A')&&(num2=='G'))||((num1=='C')&&(num2=='U')) 
        Out='S';  
    elseif ((num1=='U')&&(num2=='A'))||((num1=='G')&&(num2=='C'))||((num1=='W')&&(num2=='M'))||((num1=='N')&&(num2=='S'))||...
           ((num1=='S')&&(num2=='N'))||((num1=='M')&&(num2=='W'))||((num1=='C')&&(num2=='G'))||((num1=='A')&&(num2=='U')) 
        Out='M';  
    end
end

end