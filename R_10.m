clc;
clear;
close all;

lambda = input('Enter the wavelength in meter(m): ');
N = input('Enter the no of elements: ');
alpha = input('Enter the progressive phase (in rad): ');
d = input('Enter the separation distance in meter(m): ');

beta = 2*pi/lambda;
theta = 0 : pi/180 : 2*pi;
psi = alpha + beta*d*cos(theta);

e = abs(sin(N*psi/2) ./ (N*sin(psi/2) + eps));

polarplot(theta, e, 'LineWidth', 1.5);
set(gca, 'ThetaZeroLocation', 'top', 'ThetaDir', 'clockwise');
title('Normalized Array Factor Radiation Pattern');
