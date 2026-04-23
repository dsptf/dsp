clear all;
close all;
clc;

n = -100:1:100;
step_size = 0.001*pi;
omega_x = -pi:step_size:pi;

a = 0.9;

% Exponential Signal x(n) = a^n u(n)
x_n = zeros(1,length(n));
x_n(n>=0) = a.^n(n>=0);

% Plot time domain
figure;
subplot(2,1,1);
stem(n,abs(x_n));
xlabel('n');
ylabel('x(n)');
title('Exponential Signal');

% Energy in Time Domain
energy_time = sum(abs(x_n).^2);

% DTFT (matrix method)
expo_x = exp(-1j * omega_x.' * n);
F_omega = x_n * expo_x.';

% Plot frequency domain
subplot(2,1,2);
plot(omega_x/pi, abs(F_omega));
xlabel('\omega/\pi');
ylabel('|X(\omega)|');
title('Frequency Domain');

% Energy in Frequency Domain
energy_freq = (1/(2*pi)) * trapz(omega_x, abs(F_omega).^2);

% Display results
disp('Energy in Time Domain:');
disp(energy_time);

disp('Energy in Frequency Domain:');
disp(energy_freq);