function [x,y,z,r,B]=feature_assign(num)

% t=0;
% num=double(num);
% for i=1:2:56
%         t=t+1;
%         dec_num(t)=num(i)*16+num(i+1);
% end
% 
% for i=1:8
%     x(i)=0.5+bitxor(bitxor(bitxor(bitxor(dec_num(i),dec_num(i+1)),dec_num(i+2)),dec_num(i+3)),dec_num(i+4))/10000;
%     y(i)=0.07+bitxor(bitxor(bitxor(bitxor(dec_num(i+8),dec_num(i+9)),dec_num(i+10)),dec_num(i+11)),dec_num(i+12))/10000;
%     z(i)=0.09+bitxor(bitxor(bitxor(bitxor(dec_num(i+16),dec_num(i+17)),dec_num(i+18)),dec_num(i+19)),dec_num(i+20))/10000;
%     r(i)=3.99+bitxor(bitxor(bitxor(bitxor(dec_num(i+2),dec_num(i+4)),dec_num(i+6)),dec_num(i+8)),dec_num(i+10))/100000;
%     B(i)=6+bitxor(bitxor(bitxor(bitxor(dec_num(i+3),dec_num(i+6)),dec_num(i+9)),dec_num(i+12)),dec_num(i+15))/100000;
% end

t=0;
num=double(num);
for i=1:2:64
    t=t+1;
    dec_num(t)=num(i)*16+num(i+1);
end

for i=1:8
    x(i)=0.5+bitxor(bitxor(bitxor(bitxor(dec_num(i),dec_num(i+1)),dec_num(i+2)),dec_num(i+3)),dec_num(i+4))/10000;
    y(i)=0.07+bitxor(bitxor(bitxor(bitxor(dec_num(i+8),dec_num(i+9)),dec_num(i+10)),dec_num(i+11)),dec_num(i+12))/10000;
    z(i)=0.09+bitxor(bitxor(bitxor(bitxor(dec_num(i+16),dec_num(i+17)),dec_num(i+18)),dec_num(i+19)),dec_num(i+20))/10000;
    r(i)=3.99+bitxor(bitxor(bitxor(bitxor(dec_num(i+4),dec_num(i+9)),dec_num(i+14)),dec_num(i+19)),dec_num(i+24))/100000;
    B(i)=6+bitxor(bitxor(bitxor(bitxor(dec_num(i),dec_num(i+6)),dec_num(i+12)),dec_num(i+18)),dec_num(i+24))/100000;
end

end