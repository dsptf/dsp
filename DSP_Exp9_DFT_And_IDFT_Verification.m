clc;
clear;
close all;

N = 512;
K = N;

% Preallocate
x = zeros(1,N);

% Input Signal
for ii = 1:N
    x(ii) = exp(-0.01*(ii-1));
end

t2 = cputime;

% Preallocate exponential matrix
expo_x = zeros(K,N);

% Compute DFT matrix
for ii = 1:K
    for iii = 1:N
        expo_x(ii,iii) = exp(-1j*(2*pi/N)*(ii-1)*(iii-1));
    end
end

% DFT
X = expo_x * x';

% IDFT
x2 = (1/N) * (expo_x') * X;

Time_final2 = cputime - t2;

% Plots
subplot(3,1,1);
stem(x);
title('Original Signal');

subplot(3,1,2);
stem(abs(X));
title('Magnitude Spectrum');

subplot(3,1,3);
stem(real(x2)); % Take real part (numerical errors)
title('Reconstructed Signal (IDFT)');