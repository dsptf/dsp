% Exp4B: To prove Sampling Theorem for Multiple Frequency Signal
clc;
clear all;
close all;

% Signal Parameter

f1=1000;     % Signal 1 frequency=1khz
f2=1900;     % Signal 2 frequency=1.9khz
fmax=max(f1,f2);    % Maximum frequency componenet of the signal
T=1/min(f1,f2);     % Signal period of the entire path
t=0:0.01*T:2*T;     % Time index

% Generate the Orignal Signal and Plot it
x = cos(2*pi*f1*t) + cos(2*pi*f2*t);       % Composite signal
subplot(2,2,1);
plot(t,x);
grid on;
title('Continuous Time Signal');
xlabel('t');
ylabel('x(t)');

% Plot it for Undersampling fs<2fm
fs_under = 1.2 * fmax;   % fs < 2*fmax
n1 = 0:1/fs_under:2*T;
x1 = cos(2*pi*f1*n1) + cos(2*pi*f2*n1);

subplot(2,2,2);
stem(n1,x1); 
hold on;
plot(n1,x1,'r'); 
grid on; 
hold off;
title('Undersampling condition (fs < 2fmax)');
xlabel('n'); 
ylabel('x[n]');

% Plot it for Oversampling fs>2fm
fs_over = 10 * fmax;     % fs > 2*fmax
n2 = 0:1/fs_over:2*T;
x2 = cos(2*pi*f1*n2) + cos(2*pi*f2*n2);

subplot(2,2,3);
stem(n2,x2); 
hold on;
plot(n2,x2,'r'); 
grid on; 
hold off;
title('Oversampling condition (fs > 2fmax)');
xlabel('n'); 
ylabel('x[n]');

% Plot it for Critical Sampling fs>2fm
fs_critical = 2 * fmax;  % fs = 2*fmax
n3 = 0:1/fs_critical:2*T;
x3 = cos(2*pi*f1*n3) + cos(2*pi*f2*n3);

subplot(2,2,4);
stem(n3,x3); 
hold on;
plot(n3,x3,'r'); 
grid on; 
hold off;
title('Critical Sampling condition (fs = 2fmax)');
xlabel('n');
ylabel('x[n]');