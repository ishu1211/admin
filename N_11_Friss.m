clc;
clear;
close all;

Pt = 1;            % Transmitted power 
Gt = 10^(2/10);    % Transmitting antenna gain 
Gr = 10^(2/10);    % Receiving antenna gain 
f = 2.4e9;         % Operating frequency (1 GHz)
c = 3e8;           % Speed of light (m/s)

lambda = c/f;
R = 1:1:20;

Pr = Pt*Gt*Gr*(lambda./(4*pi*R)).^2;
Pr_dBm = 10*log10(Pr*1000);

fprintf('Frequency = %.2f GHz\n',f/1e9);
fprintf('Wavelength = %.3f m\n',lambda);
fprintf('\nDistance(m) Received Power(dBm)\n');

for i = 1:length(R)
    fprintf('%6.1f       %8.2f\n',R(i),Pr_dBm(i));
end

figure;
plot(R,Pr_dBm,'bo-','LineWidth',2);
grid on;
xlabel('Distance between antennas (m)');
ylabel('Received Power (dBm)');
title('Friis Transmission Equation');