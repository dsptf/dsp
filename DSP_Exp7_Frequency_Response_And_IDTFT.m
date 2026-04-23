clc;
clear;
close all;

n = -100:100;
omega_x = -pi:0.01:pi;

% Preallocate
X_model = zeros(1,length(omega_x));
X_n = zeros(1,length(n));

% Frequency Response
for i = 1:length(omega_x)
    X_model(i) = 1 / (1 - 0.5 * exp(-1*1j * omega_x(i)));
end

% Plot Magnitude Response
subplot(2,1,1);
plot(omega_x, abs(X_model), 'LineWidth', 1.5);
xlabel('\omega');
ylabel('|X(\omega)|');
title('Magnitude of Frequency Response');
grid on;

% IDTFT (Correct Formula: e^{+jwn})
for i = 1:length(n)
    temp = X_model .* exp(1j * n(i) * omega_x);
    X_n(i) = (1/(2*pi)) * trapz(omega_x, temp);
end

% Plot Time Domain Signal
subplot(2,1,2);
stem(n, real(X_n));
xlabel('n');
ylabel('x(n)');
title('Time Domain Signal using IDTFT');
grid on;