clc;
clear;
close all;

P_t = 10;          % Transmitted power (10 W = 40 dBm)
Gt_dB = 10;        % Transmitting antenna gain (10 dBi)
Gr_dB = 5;         % Receiving antenna gain (5 dBi)
f = 1e9;           % Operating frequency (1 GHz)
c = 3e8;           % Speed of light (m/s)

Gt = 10^(Gt_dB/10);
Gr = 10^(Gr_dB/10);
lambda = c/f;
R = 1:1:100;

Pr = P_t*Gt*Gr*(lambda ./(4*pi*R)).^2;
Pr_dBm = 10*log10(Pr*1000);

fprintf('Frequency = %.2f GHz\n', f/1e9);
fprintf('Wavelength = %.3f m\n', lambda);
fprintf('\n Distance(m) Received Power(dBm)\n');
for i = 1:length(R)
    fprintf('%6.1f %8.2f\n', R(i), Pr_dBm(i));
end

figure;
plot(R, Pr_dBm, 'bo-', 'LineWidth', 2);
grid on;
title('Friis Transmission Equation');
xlabel('Distance Between Antennas(m)');
ylabel('Received Power(dBm)');
