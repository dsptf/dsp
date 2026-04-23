% Exp-2B: Linear Convolution of Discrete-Time Signals with time indexing
clear all;
close all;
clc;

% Input Signal and starting indices
x = input('Enter the input signal x[n] = ');
n1 = input('Enter the starting index of x[n] = ');

h = input('Enter the input signal h[n] = ');
n2 = input('Enter the starting index of h[n] = ');

% Lengths
Lx = length(x);
Lh = length(h);

% Time Axes
T1 = n1 : n1+Lx-1;   % Index of x[n]
T2 = n2 : n2+Lh-1;   % Index of h[n] 

% Length of Output
N = Lx + Lh - 1;

% Starting index of y[n]
n3 = n1 + n2;
T3 = n3 : n3+N-1;   % Index of y[n]

% Convolution using MATLAB command
y1 = conv(x, h);

% Manual convolution
x_pad = [x zeros(1, N-Lx)];
h_pad = [h zeros(1, N-Lh)];
y = zeros(1, N);

for n = 1:N
    for k = 1:n
        y(n) = y(n) + x_pad(k)*h_pad(n-k+1);
    end
end

% Display
disp("Manual Convolution y[n] = ");
disp(y);

disp("Using conv() y[n] = ");
disp(y1);

% Plotting
subplot(4,1,1);
stem(T1, x, 'filled');
xlabel('n'); ylabel('x[n]');
title('Input Signal x[n]');

subplot(4,1,2);
stem(T2, h, 'filled');
xlabel('n'); ylabel('h[n]');
title('Input Signal h[n]');

subplot(4,1,3);
stem(T3, y, 'filled');
xlabel('n'); ylabel('y[n]');
title('Manual Convolution Result');

subplot(4,1,4);
stem(T3, y1, 'filled');
xlabel('n'); ylabel('y_1[n]');
title('Using MATLAB conv()');