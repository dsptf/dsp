% To prove Sampling Theorem for Single Frequency Signal
clc;
clear all;
close all;
t=-100:0.1:100;
fm=0.02;
x=cos(2*pi*t*fm);
subplot(2,2,1);
plot(t,x);
xlabel('Time in seconds');
ylabel('x(t)');
title('Continuous Time Signal');

%Condition For Undersampling fs1<2*fm
fs1=0.02;
n=-10:10;
x1=cos(2*pi*fm*n/fs1);
subplot(2,2,2);
stem(n,x1);
hold on
subplot(2,2,2);
plot(n,x1,':');
title('Discrete Time Signal x(n) with fs1<2*fm');
xlabel('n');
ylabel('x(n)');

%Condition For Critical Sampling fs2=2*fm
fs2=0.04;
n1=-10:10;
x2=cos(2*pi*fm*n1/fs2);
subplot(2,2,3);
stem(n1,x2);
hold on
subplot(2,2,3);
plot(n1,x2,':');
title('Discrete Time Signal x(n) with fs2=2*fm');
xlabel('n');
ylabel('x(n)');

%Condition For Oversampling fs3>2*fm
fs3=0.08;
n2=-10:10;
x3=cos(2*pi*fm*n2/fs3);
subplot(2,2,4);
stem(n2,x3);
hold on
subplot(2,2,4);
plot(n2,x3,':');
title('Discrete Time Signal x(n) with fs3>2*fm');
xlabel('n');
ylabel('x(n)');