% DTFT of Double-Sided Exponential Sequence
clc;
clear;
close all;

a = 0.6;
n = -100:1:100;
omega_x = -pi:0.001*pi:pi;

% Define signal x(n) = a^|n|
x_n = a.^abs(n);

% Plot signal
subplot(3,1,1)
stem(n, x_n, 'filled')
xlabel('n')
ylabel('x(n)')
title('Double-Sided Exponential Sequence')

% DTFT Calculation
F_omega = zeros(1, length(omega_x));

for ii = 1:length(omega_x)
    expo = exp(-1j * omega_x(ii) * n);
    F_omega(ii) = sum(x_n .* expo);
end

% Magnitude Plot
subplot(3,1,2)
plot(omega_x/pi, abs(F_omega), 'LineWidth', 1.5)
xlabel('\omega / \pi')
ylabel('|X(\omega)|')
title('Magnitude Spectrum')

% Phase Plot
subplot(3,1,3)
plot(omega_x/pi, angle(F_omega), 'LineWidth', 1.5)
xlabel('\omega / \pi')
ylabel('Phase (radians)')
title('Phase Spectrum')