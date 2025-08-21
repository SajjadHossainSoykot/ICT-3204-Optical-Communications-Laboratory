%% Step Index Fiber: Acceptance Angle & Waveguide Dispersion
% ---------------------------------------------------------------
clc; clear; close all;

%% --- Fiber Parameters ---
n1     = 1.48;                 % Core refractive index
n2     = 1.46;                 % Cladding refractive index
a      = 4.5e-6;               % Core radius (m)
lambda = linspace(1.2e-6, 1.6e-6, 200);  % Wavelength range (m)
c      = 3e8;                  % Speed of light (m/s)

%% --- (a) Acceptance Angle ---
NA      = sqrt(n1^2 - n2^2);    % Numerical Aperture
theta_a = asind(NA);            % Acceptance angle (degrees)

fprintf('Numerical Aperture (NA)         = %.4f\n', NA);
fprintf('Acceptance Angle (theta_a)      = %.4f degrees\n\n', theta_a);

%% --- (b) Waveguide Dispersion (Improved Method) ---
% Normalized frequency
V = (2*pi*a./lambda) .* NA;

% Normalized propagation constant (Gloge formula for LP01)
b = (1.1428 - 0.996 ./ V).^2;
b(V <= 1.5) = 0;  % valid only for V > 1.5

% Effective refractive index
neff = sqrt(n2^2 + b .* (n1^2 - n2^2));

% Second derivative of neff wrt lambda
d2neff = gradient(gradient(neff, lambda), lambda);

% Waveguide dispersion in base units (s/m^2)
Dw = -(lambda ./ c) .* d2neff;

% Convert to ps/(nm·km)
Dw_ps = Dw * 1e6;

% Display waveguide dispersion at  = 1.55 µm
lambda_given = 1.55e-6;
[~, idx] = min(abs(lambda - lambda_given));
fprintf('Waveguide Dispersion at %.2f µm = %.6f ps/(nm·km)\n', ...
        lambda_given*1e6, Dw_ps(idx));

%% --- Plot: Waveguide Dispersion vs Wavelength ---
figure;
plot(lambda*1e6, Dw_ps, 'b-', 'LineWidth', 1.5);
xlabel('Wavelength (µm)');
ylabel('Waveguide Dispersion (ps/(nm·km))');
title('Waveguide Dispersion vs Wavelength (Step Index Fiber)');
grid on;
