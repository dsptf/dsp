% DTFT of a finite rectangular sequence
clear all;
close all;
clc;

a = 0.9;
n = -100:1:100;
No = 25;
omega_x = -pi:0.01*pi:pi;

% Preallocate
x_n = zeros(1,length(n));

% Define rectangular sequence
for ii = 1:length(n)
    if (n(ii) >= -No && n(ii) <= No)
        x_n(ii) = 1;
    else
        x_n(ii) = 0;
    end
end

% Plot signal
subplot(3,1,1);
stem(n,x_n,'filled');
xlabel('n');
ylabel('x(n)');
title('Input Signal');

% Compute DTFT
F_omega = zeros(1,length(omega_x));

for jj = 1:length(omega_x)
    expo = exp(-1j * omega_x(jj) * n);
    F_omega(jj) = sum(x_n .* expo);
end

% Correct Phase Calculation
angle_F_omega = angle(F_omega);

% Theoretical Magnitude
F_omega_theo_mag = zeros(size(omega_x));

for ii = 1:length(omega_x)
    if abs(omega_x(ii)) < 1e-6   % Handle division by zero at omega = 0
        F_omega_theo_mag(ii) = 2*No + 1;
    else
        F_omega_theo_mag(ii) = ...
            sin(omega_x(ii)*(No + 0.5)) / sin(omega_x(ii)/2);
    end
end

% Plot Magnitude
subplot(3,1,2);
plot(omega_x/pi, abs(F_omega), 'b', ...
     omega_x/pi, abs(F_omega_theo_mag), '--r','LineWidth',1.2);
xlabel('\omega / \pi');
ylabel('|F(\omega)|');
title('Magnitude Response');
legend('Computed','Theoretical');

% Plot Phase
subplot(3,1,3);
plot(omega_x/pi, angle_F_omega,'LineWidth',1.2);
xlabel('\omega / \pi');
ylabel('Phase (radians)');
title('Phase Response');
grid on;