% DFT
clc;
clear;
close all;

N = 16;
K = 16;

% Preallocate input signal
f = 2;   % frequency index
n = 0:N-1;
x = sin(2*pi*f*n/N);      % Sinusoidal Signal
   
subplot(2,1,1);
stem(0:N-1, x);
title('Input Signal x[n]');
xlabel('n');
ylabel('Amplitude');

% Preallocate exponential matrix
expo_x = zeros(K, N);

% Generate DFT matrix
for k = 1:K
    for n = 1:N
        expo_x(k,n) = exp(-1j * (2*pi/N) * (k-1) * (n-1));
    end
end

% Compute DFT
X = expo_x * x';

subplot(2,1,2);
stem(0:K-1, abs(X));
title('Magnitude of DFT X[k]');
xlabel('k');
ylabel('|X[k]|');