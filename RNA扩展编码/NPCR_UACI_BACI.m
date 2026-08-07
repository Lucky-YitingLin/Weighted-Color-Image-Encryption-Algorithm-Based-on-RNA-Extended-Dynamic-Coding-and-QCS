% 程序名称：NPCR_UACI_BACI.m
% 张勇-混沌数字图像加密，P82
% 程序描述：图像相关性分析：相关系数计算、水平、垂直及对角线相关性分析 相关系数correlation coefficient
% author by whp 2017.8.1

function nu=NPCR_UACI_BACI(P1,P2)
nu=zeros(1,3);
P1=double(P1);P2=double(P2);[M,N]=size(P1);
% NPCR计算程序：
D=(P1~=P2);nu(1)=sum(sum(D))/(M*N)*100;
fprintf('NPCR=%8.4f%%.\n',nu(1));
% UACI计算程序：
nu(2)=sum(sum(abs(P1-P2)))/(255*M*N)*100;
fprintf('UACI=%8.4f%%.\n',nu(2));
% BACI计算程序：
D=abs(P1-P2);m=0;
for i=1:M-1
    for j=1:N-1
        d=D(i:i+1,j:j+1);
        m=m+( abs(d(1,1)-d(1,2)) + abs(d(1,1)-d(2,1)) + abs(d(1,1)-d(2,2)) +...
           abs(d(1,2)-d(2,1)) + abs(d(1,2)-d(2,2)) + abs(d(2,1)-d(2,2)) )/6/255;
    end
end
nu(3)=m/( (M-1)*(N-1) )*100;
% fprintf('BACI=%8.4f%%.\n',nu(3));
end