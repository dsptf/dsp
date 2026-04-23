% Exp-2A: Linear Convolution of Discrete-Time Signals without time indexing
clear all;
close all;
clc;

x = input("Enter the input signal x[n] = ");
h = input("Enter the input signal h[n] = ");

% Lengths
n1 = length(x);
n2 = length(h);

% Output length
N = n1 + n2 - 1;
T = 0:N-1;

% Built-in convolution
y1 = conv(x,h);

% Manual convolution
x = [x zeros(1, N-n1)];
h = [h zeros(1, N-n2)];
y = zeros(1, N);

for n = 1:N
    for k = 1:n
        y(n) = y(n) + x(k)*h(n-k+1);
    end
end

% Display
disp("Manual Convolution y[n] = ");
disp(y);

disp("Using conv() y[n] = ");
disp(y1);

% Plotting
figure;

subplot(4,1,1)
stem(0:n1-1, x(1:n1), 'filled');
xlabel('n'); ylabel('x[n]');
title('Input Signal x[n]');

subplot(4,1,2)
stem(0:n2-1, h(1:n2), 'filled');
xlabel('n'); ylabel('h[n]');
title('Input Signal h[n]');

subplot(4,1,3)
stem(T, y, 'filled');
xlabel('n'); ylabel('y[n]');
title('Manual Convolution Result');

subplot(4,1,4)
stem(T, y1, 'filled');
xlabel('n'); ylabel('y[n]');
title('Using conv() Result');
