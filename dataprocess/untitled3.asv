load("5.mat")
p5=Pdata(35:77);
v5=ppv(35:77);
v5=v5/max(v5);

load("6.mat")
p6=Pdata(22:94);
v6=ppv(22:94);
v6=v6/max(v6);



vf5=[v5(2:end)' diff(v5)'];
y=p5(2:end)';
x1=v5(2:end)';x2=diff(v5)';
x3=x1^2;x4=x2^2

x=[x1,x2,x1.^2,x2.^2,x1.*x2.];

% data=table(x1,x2,y,'VariableNames',{'x1','x2','y'});

%  p5=b0+b1*x1+b2*x2+b3*x1^2+b4*x2^2+b5*x1*x2;

% m=fitlm(data,'y ~ x1+x2+x1^2+x2^2+x1:x2;');

m=fitlm(x,y);

