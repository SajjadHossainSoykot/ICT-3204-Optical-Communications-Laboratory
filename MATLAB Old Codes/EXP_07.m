% 7.	Calculate for step index fibers (using MATLAB):
% (a)	V number
% (b)	Cut off wavelength
% (c)	Waveguide dispersion at given wavelength
% (d)	Plot of waveguide dispersion with wavelength

clc;
close all;
clear;

% Define fiber parameters
a1 = 5;             % microns
a2 = 10;          % microns
n1 = 1.45;      % refractive index of core
n2 = 1.44;      % refractive index of cladding
lambda = 1.55; % wavelength in microns (can be changed for part d)

% Calculate normalized core radius
a = a1 / (a2 - a1);

% Calculate V number
V = 2*pi*a*sqrt(n1^2 - n2^2) / lambda;

% Calculate cut-off wavelength (HE11 mode)
lambda_c = 2*pi*a / sqrt(n1^2 - n2^2);

% Calculate waveguide dispersion (approximate formula for single-mode fibers)
c = 3e8; % speed of light in meters per second
beta2 = -(2*pi^3*n1^2) / (lambda^2*c*(n1^2 - n2^2)^(3/2)) * (1 - V^2);


% Display results
fprintf('V number: %.2f\n', V);
fprintf('Cut-off wavelength: %.4f microns\n', lambda_c);
fprintf('Waveguide dispersion at %.4f microns: %.4f ps^2/km\n', lambda, beta2*1e12);

% Part (d): Plot waveguide dispersion vs wavelength (modify lambda range)
lambda_range = linspace(1, 2, 100); % adjust range as needed
beta2_range = zeros(1, length(lambda_range));

for i = 1:length(lambda_range)
  lambda_tmp = lambda_range(i);
  % Recalculate V number and beta2 for each wavelength
  V_tmp = 2*pi*a*sqrt(n1^2 - n2^2) / lambda_tmp;
  beta2_range(i) = -(2*pi^3*n1^2) / (lambda_tmp^2*c*(n1^2 - n2^2)^(3/2)) * (1 - V_tmp^2);
end

plot(lambda_range*1e3, beta2_range*1e12); % convert to nm and ps^2/km
xlabel('Wavelength (nm)');
ylabel('Waveguide Dispersion (ps^2/km)');
title('Waveguide Dispersion of Step-Index Fiber');
