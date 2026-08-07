function Out = Quantum_Logistic(x0,y0,z0,len,r,B)

X(1) = x0;
Y(1) = y0;
Z(1) = z0;
%r取[0,4],B>=6
%x[0,1],y[0,0.1],z[0,0.2]
u = 200;

for i = 1:u+len-1
    X(i+1) = r*(X(i)-(abs(X(i)))^2)-r*Y(i);
    Y(i+1) = -Y(i)*exp(-2*B)+exp(-B)*r*((2-X(i)-conj(X(i)))*Y(i)-X(i)*conj(Z(i))-conj(X(i))*Z(i));
    Z(i+1) = -Z(i)*exp(-2*B)+exp(-B)*r*(2*(1-conj(X(i)))*Z(i)-2*X(i)*Y(i)-X(i));
end

Out = X(u+1:u+len);

end