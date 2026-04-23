% Circular Convolution
clear;
close all;
clc;

x1 = input('Enter First Sequence: ');
x2 = input('Enter Second Sequence: ');

N1 = length(x1);
N2 = length(x2);
N  = max(N1, N2);   % Maximum length

% Zero padding
if N1 > N2
    x2 = [x2 zeros(1, N1-N2)];
elseif N2 > N1
    x1 = [x1 zeros(1, N2-N1)];
end

% Circular convolution using MATLAB
y1 = cconv(x1, x2, N);

% Manual circular convolution
y = zeros(1, N);

for n = 1:N
    s = 0;
    for m = 1:N
        s = s + x1(m) * x2(mod(n-m, N) + 1);
    end
    y(n) = s;
end

% Display
disp("Manual Circular Convolution y[n] = ");
disp(y);

disp("Using MATLAB cconv() y[n] = ");
disp(y1);

% Plotting
subplot(4,1,1);
stem(x1,'filled');
title('Input Signal x1[n]');
grid on;

subplot(4,1,2);
stem(x2,'filled');
title('Input Signal x2[n]');
grid on;

subplot(4,1,3);
stem(y,'filled');
title('Output by Manual Circular Convolution');
grid on;

subplot(4,1,4);
stem(y1,'filled');
title('Output by MATLAB cconv()');
grid on;