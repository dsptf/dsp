% Correlation of two sequences
clear all;
close all;
clc;
x = [1 2 3 1];      % Input signal
nx = 0:3;             % Index of x

h = [1 2 1 -1];    % Impulse sequence
nh = -1:2;             % Index of h

y = xcorr(x,h);       % Correlation output

% Output index calculation
nyb = nx(1) - nh(end);
nye = nx(end) - nh(1);
ny = nyb:nye;

subplot(3,1,1)
stem(nx,x,'filled');
title('Input Sequence x[n]');
xlabel('n');
ylabel('Amplitude');

subplot(3,1,2)
stem(nh,h,'filled');
title('Impulse Sequence h[n]');
xlabel('n');
ylabel('Amplitude');

subplot(3,1,3)
stem(ny,y,'filled');
title('Correlation of Two Sequences');
xlabel('n');
ylabel('Amplitude');
