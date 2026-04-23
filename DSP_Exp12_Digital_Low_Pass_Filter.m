% Digital Low Pass Filter

clear;
close all;
clc;

% Parameters
n = 0:200;
N = 1024;
r = 32;

% Input Signal (cosine)
g = 2*cos((2*pi*r/N)*n);

% Ideal Low Pass Filter (sinc function)
% Centered at n = 100
h = (1/4)*sinc((n - 100)/4);

% Convolution (Filtering)
y = conv(h, g);

% Time index for output
ny = 0:length(y)-1;

% Plotting
subplot(3,1,1);
stem(n, h);
title('Impulse Response h(n)');
xlabel('n'); 
ylabel('h(n)');

subplot(3,1,2);
stem(n, g);
title('Input Signal g(n)');
xlabel('n'); 
ylabel('g(n)');

subplot(3,1,3);
stem(ny, y);
title('Filtered Output y(n)');
xlabel('n'); 
ylabel('y(n)');