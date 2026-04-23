% FFT of Discrete-Time Signal
clc;
clear;
close all;

N = 1024*2*200;      % Number of samples
n = 0:N-1;           % Discrete-time index

% Input Signal
x = cos((2*pi*8*n)/N);   % Discrete Cosine Signal 

% Plot input signal
subplot(2,1,1);
stem(n, x);
title('Discrete-Time Input Signal x(n)');
xlabel('n'); 
ylabel('Amplitude');

% FFT computation
t2 = cputime;
X = fft(x, N);
Time_final2 = cputime - t2;

% Plot magnitude spectrum
subplot(2,1,2);
plot(abs(X));
title('Magnitude Spectrum |X(k)|');
xlabel('Frequency Index k'); 
ylabel('Magnitude');
