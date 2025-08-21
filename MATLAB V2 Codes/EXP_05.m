%% Experiment: Graded Index Fiber Profiles
% ------------------------------------------------------------
% a) Observe acceptance angle a(r) vs. radius for different profile parameters
% b) Observe refractive index n1(r) vs. radius for different profile parameters
% ------------------------------------------------------------

clc; clear; close all;

%% --- Fiber Parameters ---
n1_0  = 1.5;            % Peak refractive index at the core center
n2    = 1.48;           % Cladding refractive index
a     = 25e-6;          % Core radius (25 µm)
Delta = (n1_0 - n2) / n1_0;  % Relative index difference

r = linspace(0, a, 500);    % Radial positions from core center to edge

% Profile parameters (g values)
g_values = [1, 2, 10];      % Triangular, parabolic, near step-index

%% --- Create Figure with Subplots ---
figure('Name', 'Graded Index Fiber Profiles');

% Subplot 1: Acceptance Angle a(r)
subplot(2,1,1); hold on; grid on;
title('a) Acceptance Angle \theta_a(r) vs. Radius');
xlabel('Radius r (\mum)');
ylabel('\theta_a (degrees)');

% Subplot 2: Refractive Index Profile n1(r)
subplot(2,1,2); hold on; grid on;
title('b) Core Refractive Index n_1(r) vs. Radius');
xlabel('Radius r (\mum)');
ylabel('Refractive Index, n_1(r)');

%% --- Loop Over Different g Values ---
for g = g_values
    
    % Core refractive index profile
    n1_r = n1_0 * sqrt(1 - 2 * Delta * (r/a).^g);
    
    % Numerical Aperture profile
    NA_r = sqrt(max(n1_r.^2 - n2^2, 0));   % Clamp negatives to zero
    
    % Acceptance angle profile (degrees)
    theta_a = real(asind(min(NA_r, 1)));   % Clamp NA  1
    
    % --- Plot Results ---
    
    % a(r) curve
    subplot(2,1,1);
    plot(r*1e6, theta_a, 'LineWidth', 2, ...
         'DisplayName', ['g = ' num2str(g)]);
    
    % n1(r) curve
    subplot(2,1,2);
    plot(r*1e6, n1_r, 'LineWidth', 2, ...
         'DisplayName', ['g = ' num2str(g)]);
end

%% --- Add Legends ---
subplot(2,1,1); legend('show', 'Location', 'best');
subplot(2,1,2); legend('show', 'Location', 'best');
