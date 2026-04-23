clc;
clear all;
close all;

No = 25;
n = -100:1:100;
omega_x = -pi:0.001*pi:pi;

% Preallocate exponential matrix
expo_x = zeros(length(omega_x), length(n));

% Exponential matrix
for jj = 1:length(omega_x)
    for ii = 1:length(n)
        expo_x(jj,ii) = exp(-1j * omega_x(jj) * n(ii));
    end
end

% Preallocate signals
x_n   = zeros(1,length(n));
g_n_1 = zeros(1,length(n));
g_n_2 = zeros(1,length(n));

for ii = 1:length(n)

    if (n(ii) < -16)
        x_n(ii)=0; g_n_1(ii)=0; g_n_2(ii)=0;

    elseif (n(ii) >= -16 && n(ii) <= -10)
        x_n(ii)=0; g_n_1(ii)=1; g_n_2(ii)=0;

    elseif (n(ii) > -10 && n(ii) < 10)
        x_n(ii)=6; g_n_1(ii)=1; g_n_2(ii)=1;

    elseif (n(ii) >= 10 && n(ii) < 16)
        x_n(ii)=2; g_n_1(ii)=1; g_n_2(ii)=0;

    else
        x_n(ii)=0; g_n_1(ii)=0; g_n_2(ii)=0;
    end
end

% Plot time domain signals
subplot(3,2,1)
stem(n,x_n)
xlabel('n'); ylabel('x(n)');

subplot(3,2,3)
stem(n,g_n_1)
xlabel('n'); ylabel('g_1(n)');

subplot(3,2,5)
stem(n,g_n_2)
xlabel('n'); ylabel('g_2(n)');

% Preallocate DTFT outputs
X_omega  = zeros(1,length(omega_x));
G1_omega = zeros(1,length(omega_x));
G2_omega = zeros(1,length(omega_x));

% DTFT calculations
X_omega  = DTFT_of_sqn(expo_x, x_n, length(omega_x));
G1_omega = DTFT_of_sqn(expo_x, g_n_1, length(omega_x));
G2_omega = DTFT_of_sqn(expo_x, g_n_2, length(omega_x));

% Frequency plots
subplot(3,2,2)
plot(omega_x/pi, abs(X_omega))
xlabel('\omega/\pi'); ylabel('|X(\omega)|');

subplot(3,2,4)
plot(omega_x/pi, abs(G1_omega))
xlabel('\omega/\pi'); ylabel('|G_1(\omega)|');

subplot(3,2,6)
plot(omega_x/pi, abs(G2_omega))
xlabel('\omega/\pi'); ylabel('|G_2(\omega)|');

% Linearity verification
F_omega_2 = 2*G1_omega + 4*G2_omega;

figure;
plot(omega_x/pi, abs(F_omega_2), '--r', ...
     omega_x/pi, abs(X_omega));
legend('2G_1(\omega)+4G_2(\omega)', 'X(\omega)');
xlabel('\omega/\pi');
ylabel('|X(\omega)|');
title('Verification of Linearity Property');

% Function
function X = DTFT_of_sqn(expo, x, L)
    X = zeros(1, L);
    for k = 1:L
        X(k) = sum(x .* expo(k, :));
    end
end