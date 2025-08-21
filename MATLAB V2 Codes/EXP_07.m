clc; clear; close all;

% Wavelength range in micrometers
lambda = linspace(0.4, 2.0, 500);   % �m

% Constants (approximate for silica fibers)
A = 0.8;        % Absorption coefficient constant
lambda0 = 1.1;  % Reference wavelength (�m)
B = 0.003;      % Rayleigh scattering constant

% Absorption Loss (dB/km)
alpha_a = A * exp(-lambda / lambda0);

% Rayleigh Scattering Loss (dB/km)
alpha_s = B ./ (lambda.^4);

% Total Loss (dB/km)
alpha_total = alpha_a + alpha_s;

% Plotting
figure;
plot(lambda, alpha_a, 'b--', 'LineWidth', 1.5); hold on;
plot(lambda, alpha_s, 'r--', 'LineWidth', 1.5);
plot(lambda, alpha_total, 'k-', 'LineWidth', 2);

xlabel('Wavelength (\mum)', 'FontSize', 12);
ylabel('Loss (dB/km)', 'FontSize', 12);
title('Loss vs. Wavelength for Silica Optical Fiber', 'FontSize', 14);
legend('Absorption Loss', 'Scattering Loss', 'Total Loss', 'Location', 'northeast');
grid on;

% Display results in Command Window
fprintf('Wavelength (�m)   Absorption (dB/km)   Scattering (dB/km)   Total Loss (dB/km)\n');
fprintf('----------------  ------------------  -------------------  -------------------\n');

% Print values at selected intervals
for i = 1:25:length(lambda)
    fprintf('%0.3f               %0.4f               %0.4f              %0.4f\n', ...
        lambda(i), alpha_a(i), alpha_s(i), alpha_total(i));
end
