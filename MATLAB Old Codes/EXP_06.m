% 6.	Calculate for pure Silica fibers (using MATLAB):
% (a)	Graph for refractive index (n) with wavelength (lamda)
% (b)	Graph for dn/d_lamda with wavelength (lamda)
% (c)	Graph for d^2 n/d*lamda^2 with wavelength (lamda)
% (d)	Graph for material dispersion (Dm) with wavelength
% (e)	Calculate material Dispersion (Dm) at given wavelength
% (f)	Find Zero material dispersion wavelength


clc;
clear;
close all;


% Define constants and Sellmeier coefficients for pure silica fibers
lambda = linspace(0.3, 2, 1000); % Wavelength range from 0.3 µm to 2 µm
B1 = 0.6961663;
B2 = 0.4079426;
B3 = 0.8974794;
C1 = 0.0684043^2;
C2 = 0.1162414^2;
C3 = 9.896161^2;

% (a) Graph for refractive index (n) with wavelength (lambda)
n = sqrt(1 + (B1*lambda.^2)./(lambda.^2 - C1) + (B2*lambda.^2)./(lambda.^2 - C2) + (B3*lambda.^2)./(lambda.^2 - C3));
subplot(4,1,1);
plot(lambda, n);
xlim([0.3 2]);
xlabel('Wavelength (\mum)');
ylabel('Refractive Index (n)');
title('Refractive Index vs. Wavelength');

% (b) Graph for dn/d_lambda with wavelength (lambda)
dn_dlambda = gradient(n, lambda);
subplot(4,1,2);
plot(lambda, dn_dlambda);
xlim([0.3 2]);
xlabel('Wavelength (\mum)');
ylabel('dn/d\lambda');
title('First Derivative of Refractive Index with Wavelength');

% (c) Graph for d^2n/dlambda^2 with wavelength (lambda)
d2n_dlambda2 = gradient(dn_dlambda, lambda);
subplot(4,1,3);
plot(lambda, d2n_dlambda2);
xlim([0.3 2]);
xlabel('Wavelength (\mum)');
ylabel('d^2n/d\lambda^2');
title('Second Derivative of Refractive Index with Wavelength');

% (d) Graph for material dispersion (Dm) with wavelength
Dm = (lambda.^3 .* d2n_dlambda2) / (2 * pi * 3e8);
subplot(4,1,4);
plot(lambda, Dm);
xlim([0.3 2]);
xlabel('Wavelength (\mum)');
ylabel('Material Dispersion (Dm)');
title('Material Dispersion vs. Wavelength');

% (e) Calculate material Dispersion (Dm) at given wavelength
given_wavelength = 1.55; % Given wavelength in µm
idx = find(abs(lambda - given_wavelength) == min(abs(lambda - given_wavelength)));
dispersion_at_given_wavelength = Dm(idx);
fprintf('Material Dispersion at %.2f µm: %.4e s/m^2\n', given_wavelength, dispersion_at_given_wavelength);

% (f) Find Zero material dispersion wavelength
zero_dispersion_wavelength = lambda(abs(Dm) == min(abs(Dm)));
fprintf('Zero Material Dispersion Wavelength: %.2f µm\n', zero_dispersion_wavelength);
