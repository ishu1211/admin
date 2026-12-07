clc; clear; close all;

G = 10^(2/10);
lambda = 3e8 / 2.4e9;
R = 1:20;

Pr = 1 * G * G * (lambda ./ (4*pi*R)).^2;
Pr_dBm = 10*log10(Pr * 1000);

fprintf('Frequency = 2.40 GHz\nWavelength = %.3f m\n\nDistance(m) Received Power(dBm)\n', lambda);
fprintf('%6.1f       %8.2f\n', [R; Pr_dBm]);

plot(R, Pr_dBm, 'bo-', 'LineWidth', 2); grid on;
xlabel('Distance between antennas (m)');
ylabel('Received Power (dBm)');
title('Friis Transmission Equation');