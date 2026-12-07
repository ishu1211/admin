clc;
clear;
close all;

N = [3 4 5 7];
d = 0.5;
beta = 23;

theta = 0:1:360;
psi = 2*pi*d*cosd(theta) + deg2rad(beta);

figure;
pax = polaraxes;
hold(pax,'on');

for n = N
    AF = abs(sin(n*psi/2)./(n*sin(psi/2)));
    AF(abs(sin(psi/2)) < 1e-10) = 1;

    polarplot(pax,deg2rad(theta),AF,'LineWidth',1.5);
end

pax.ThetaZeroLocation = 'top';
pax.ThetaDir = 'clockwise';

title(pax,'Radiation Pattern (d/\lambda = 0.5, \beta = 23^\circ)');
legend(pax,'N=3','N=4','N=5','N=7');
grid(pax,'on');