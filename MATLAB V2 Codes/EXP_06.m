%% Exp-6: Pure Silica Fibers
% -------------------------------------------------------------
% a) Refractive index (n) vs. wavelength ()
% b) Material dispersion (Dm) vs. wavelength ()
% -------------------------------------------------------------

clc; clear; close all;

%% --- Constants & Sellmeier Coefficients for Pure Silica ---
lambda = linspace(0.3e-6, 2e-6, 1000);   % Wavelength range (meters)
c      = 2.998e8;                        % Speed of light (m/s)

% Sellmeier coefficients (for fused silica)
B1 = 0.6961663;
B2 = 0.4079426;
B3 = 0.8974794;
C1 = (0.0684043e-6)^2;   % Resonance wavelengths squared (m^2)
C2 = (0.1162414e-6)^2;
C3 = (9.896161e-6)^2;

%% --- (a) Refractive Index (n) vs. Wavelength ---
n = sqrt( 1 + ...
          (B1*lambda.^2) ./ (lambda.^2 - C1) + ...
          (B2*lambda.^2) ./ (lambda.^2 - C2) + ...
          (B3*lambda.^2) ./ (lambda.^2 - C3) );

%% --- (b) Material Dispersion (Dm) vs. Wavelength ---
% Numerical 2nd derivative of refractive index
d2n_dlambda2 = gradient(gradient(n, lambda), lambda);

% Material dispersion formula
Dm_SI = -(lambda ./ c) .* d2n_dlambda2;   % Units: s/m^2

% Convert to ps/(nm·km)
Dm_ps = Dm_SI * 1e6;

%% --- Plot Results ---
figure('Name', 'Pure Silica Fiber Properties');

% Subplot (a): Refractive Index
subplot(2,1,1);
plot(lambda*1e6, n, 'b', 'LineWidth', 2);
xlim([0.3 2]);
xlabel('Wavelength \lambda (\mum)');
ylabel('Refractive Index n');
title('a) Refractive Index vs. Wavelength');
grid on;

% Subplot (b): Material Dispersion
subplot(2,1,2);
plot(lambda*1e6, Dm_ps, 'r', 'LineWidth', 2);
xlim([0.3 2]);
ylim([-200 100]);   % Focused range for visibility
xlabel('Wavelength \lambda (\mum)');
ylabel('Material Dispersion D_m (ps/nm·km)');
title('b) Material Dispersion vs. Wavelength');
grid on;
yline(0, '--k');    % Zero-dispersion reference line
