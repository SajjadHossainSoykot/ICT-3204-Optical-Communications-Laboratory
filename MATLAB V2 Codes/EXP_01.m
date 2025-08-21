%% Optical Fiber Analysis: Step Index Fiber
% Calculates Numerical Aperture, V-number, Propagation Constant, 
% and Cutoff Wavelength. Also plots β vs V-number and V-number vs λ.
% ---------------------------------------------------------------
clc; clear; close all;

%% --- Fiber Parameters ---
n1     = 1.48;                 % Core refractive index
n2     = 1.46;                 % Cladding refractive index
a      = 4.1e-6;               % Core radius (in meters)
lambda = linspace(0.8e-6, 1.6e-6, 500);  % Wavelength range (m)
c      = 3e8;                  % Speed of light (m/s)

%% --- (a) Fundamental Calculations ---

% Numerical Aperture (NA)
NA = sqrt(n1^2 - n2^2);

% V-number as a function of wavelength
V = (2 * pi * a ./ lambda) * NA;

% Normalized propagation constant 'b' (using Gloge's approximation)
b = (1.1428 - 0.996 ./ V).^2;
b(V <= 1.5) = 0;  % Gloge's formula valid only for V > 1.5

% Effective refractive index (neff)
neff = sqrt(n2^2 + b .* (n1^2 - n2^2));

% Propagation constant (β)
beta = (2 * pi ./ lambda) .* neff;

% Cutoff condition (for LP11 mode)
V_cutoff = 2.405;                      
lambda_c = (2 * pi * a * NA) / V_cutoff;  % Cutoff wavelength

%% --- Display Results ---
fprintf('Numerical Aperture (NA)  : %.4f\n', NA);
fprintf('Cutoff Wavelength (λc)   : %.4e meters (%.1f nm)\n\n', ...
         lambda_c, lambda_c * 1e9);

% Table header
fprintf('  Wavelength (nm)     V-number        Propagation Constant β (rad/m)\n');
fprintf('--------------------------------------------------------------------------\n');

% Print every 50th value to limit output
for i = 1:50:length(lambda)
    fprintf('%12.2f        %8.4f              %15.4e\n', ...
            lambda(i) * 1e9, V(i), beta(i));
end

%% --- (b) Plot: Propagation Constant β vs V-number ---
figure;
plot(V, beta, 'b-', 'LineWidth', 2);
xlabel('V-number');
ylabel('Propagation Constant β (rad/m)');
title('Propagation Constant β vs V-number');
grid on;

%% --- (c) Plot: Wavelength vs V-number ---
figure;
plot(lambda * 1e9, V, 'r-', 'LineWidth', 2);
xlabel('Wavelength (nm)');
ylabel('V-number');
title('Wavelength vs V-number');
grid on;
