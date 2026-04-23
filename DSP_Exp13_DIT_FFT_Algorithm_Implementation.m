% DIT FFT
clc;
clear;
close all;

x = input('Enter input sequence: ');

% Zero padding to next power of 2
N = length(x);
p = nextpow2(N);
x = [x zeros(1, 2^p - N)];

N = length(x);
S = log2(N);

% Bit reversal
x = bitrevorder(x);

% FFT Computation
for stage = 1:S
    
    M = 2^stage;        % Group size
    half = M/2;
    
    for k = 0:(N/M)-1   % Number of groups
        
        for n = 0:half-1   % Butterflies
            
            index1 = k*M + n + 1;
            index2 = index1 + half;
            
            w = exp(-1i*2*pi*n/M);
            
            temp = w * x(index2);
            
            x(index2) = x(index1) - temp;
            x(index1) = x(index1) + temp;
            
        end
    end
end

X = x;

disp('FFT output:');
disp(X);

% Plot
k = 0:N-1;

figure;

subplot(2,1,1)
stem(k,abs(X),'filled')
xlabel('k')
ylabel('|X(k)|')
title('Magnitude Spectrum')
grid on

subplot(2,1,2)
stem(k,angle(X),'filled')
xlabel('k')
ylabel('Phase')
title('Phase Spectrum')
grid on