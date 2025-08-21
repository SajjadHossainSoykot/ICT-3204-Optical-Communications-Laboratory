%% Graded Index Fiber: Acceptance Angle & Waveguide Dispersion
% -------------------------------------------------------------
clc; clear; close all;

%% --- Fiber Parameters ---
n1     = 1.48;                 % Core center refractive index (peak)
n2     = 1.46;                 % Cladding refractive index
a      = 25e-6;                % Core radius (m)
g      = 2;                    % Profile parameter (g=2  parabolic)
lambda = linspace(1.2e-6, 1.6e-6, 200);  % Wavelength range (m)
c      = 3e8;                  % Speed of light (m/s)

%% --- (a) Acceptance Angle ---
NA      = sqrt(n1^2 - n2^2);    % Max Numerical Aperture at r=0
theta_a = asind(NA);            % Max acceptance angle (degrees)

fprintf('Maximum Numerical Aperture (NA)      = %.4f\n', NA);
fprintf('Maximum Acceptance Angle (theta_a)   = %.4f degrees\n\n', theta_a);

%% --- (b) Waveguide Dispersion ---
% Normalized frequency
V = (2*pi*a./lambda) .* NA;

% Normalized propagation constant (approx for g=2 GRIN fiber)
b = 1 - (2 ./ V);
b(b < 0) = 0;  % avoid negative values

% Effective refractive index
neff = n2 + b .* (n1 - n2);

% Propagation constant
beta = (2*pi ./ lambda) .* neff;

% Numerical 2nd derivative of beta wrt wavelength
d2beta = gradient(gradient(beta, lambda), lambda);

% Waveguide dispersion in base units (s/m^2)
Dw = -(lambda ./ c) .* d2beta;

% Convert to ps/(nm·km)
Dw_ps = Dw * 1e6;

% Display value at  = 1.55 µm
lambda_given = 1.55e-6;
[~, idx] = min(abs(lambda - lambda_given));
fprintf('Waveguide Dispersion at %.2f µm = %.6f ps/(nm·km)\n', ...
        lambda_given*1e6, Dw_ps(idx));

%% --- Plot: Waveguide Dispersion vs Wavelength ---
figure;
plot(lambda*1e6, Dw_ps, 'r-', 'LineWidth', 1.5);
xlabel('Wavelength (µm)');
ylabel('Waveguide Dispersion (ps/(nm·km))');
title('Waveguide Dispersion vs Wavelength (Graded Index Fiber)');
grid on;
