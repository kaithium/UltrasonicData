
%%
clear;clc
load("1.mat")

p1=Pdata(9:73);
v1=ppv(9:73);

load("2.mat")

p2=Pdata(19:110);
v2=ppv(19:110);

load("3.mat")

p3=Pdata(31:70);
v3=ppv(31:70);

load("4.mat")

p4=Pdata(10:34);
v4=ppv(10:34);


load("5.mat")
p5=Pdata(35:77);
v5=ppv(35:77);
v5=v5/max(v5);

load("6.mat")
p6=Pdata(22:94);
v6=ppv(22:94);
v6=v6/max(v6);


%%



m=polyfit(v5,p5,3);

pre2=polyval(m,v2);
pre3=polyval(m,v3);
pre4=polyval(m,v4);
pre5=polyval(m,v5);
pre6=polyval(m,v6);





%%
% figure(1)
% subplot(3,1,1)
% plot(v2,p2,'r');
% hold on
% plot(v2,pre2,'--')
% 
% subplot(3,1,2)
% plot(v3,p3)
% hold on
% plot(v3,pre3,'--')
% 
% subplot(3,1,3)
% plot(v4,p4)
% hold on
% plot(v4,pre4,'--')
% 
% figure(2)
% bar(abs(pre3-p3));
% 
% figure(3)
% bar(abs(pre2-p2));
% 
% 
% figure
% plot(v4,p4)
% hold on
% plot(v4,pre4,'--')
% 
% figure
% bar(abs(pre4-p4));


%%

figure
plot(v5,p5)
hold on
plot(v5,pre5,'--')

figure
bar(abs(pre5-p5));

%%
figure
plot(v6,p6)
hold on
plot(v6,pre6,'--')

figure
bar(abs(pre6-p6));

%%

plot(p5)
hold on
plot(p6)
