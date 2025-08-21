% 8.	Calculate (using MATLAB):
% (a)The Rayleigh Scattering Loss for Silica Fibers.
% (b) Plot a graph for Loss with wavelength

clc;
clear;
close all;

% Fiber Parameters....
lambda = 0.63e-6;    % Operating Wavelength (meters)
n = 1.46;                 % Refractive Index
T_f = 1400;             % Fictive Temperature (Kelvin)
Beta_c = 7e-11;      % Isothermal compressibility at fictive temperature
p = 0.286;               % Photoelastic coefficient
k = 1.381e-23;       % Boltzmann constant

% Define wavelength range for plotting (optional)
lambda_range = linspace(0.4e-6, 1.6e-6, 100);  % Wavelength range in meters (0.4 to 1.6 microns)

% Calculate Rayleigh Scattering Coefficient for each wavelength
gamma_r = (8*(pi^3) * (n.^8) * (p^2) * Beta_c * k * T_f) ./ (3 * lambda_range.^4);

% Calculate transmission loss factor per kilometer
L = 1000;  % meters
X_i = exp(-gamma_r * L);

% Calculate Attenuation (Optional for single wavelength)
Attenuation = 10*log10(1./X_i(1));  % Calculate for operating wavelength

% Plot Attenuation vs Wavelength (optional)
plot(lambda_range*1e6, 10*log10(1./X_i));  % Convert lambda to microns for plot
xlabel('Wavelength (\mum)');
ylabel('Attenuation (dB/km)');
title('Rayleigh Scattering Loss in Silica Fiber');
grid on;

% Display results
disp("Rayleigh Scattering Coefficient: ");
disp(gamma_r(1));  % Display for operating wavelength
disp("Transmission Loss Factor: ");
disp(X_i(1));

if exist('Attenuation', 'var')
  disp('The Rayleigh Scattering Loss for Silica Fibers (at operating wavelength): ');
  disp(Attenuation);
end

