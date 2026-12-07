clc; clear; close all;

theta = 0:360;
psi = pi*cosd(theta) + deg2rad(23);

for n = [3 4 5 7]
    AF = abs(sin(n*psi/2) ./ (n*sin(psi/2) + eps));
    polarplot(deg2rad(theta), AF, 'LineWidth', 1.5); hold on;
end

set(gca, 'ThetaZeroLocation', 'top', 'ThetaDir', 'clockwise');
title('Radiation Pattern (d/\lambda = 0.5, \beta = 23^\circ)');
legend('N=3', 'N=4', 'N=5', 'N=7');