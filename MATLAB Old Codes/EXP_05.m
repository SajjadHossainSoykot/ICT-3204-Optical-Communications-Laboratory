% Define core and cladding refractive indexes
n_core = 1.48;
n_clad = 1.46;

% Define core radius
core_radius = 50; % microns

% Define number of points for core and cladding
n_points_core = 100;
n_points_clad = 100;

% Generate radial positions
r_core = linspace(0, core_radius, n_points_core);
r_clad = linspace(core_radius, core_radius + 20, n_points_clad); % Cladding with some thickness

% Calculate refractive index profile
n_profile = ones(1, n_points_core + n_points_clad) * n_clad;
n_profile(1:n_points_core) = n_core;

% Define meridional ray angle (in radians)
theta = 10*pi/180; % Adjust for desired angle

% Calculate ray constants
k_core = n_core * sqrt(2*pi/lambda - n_clad^2); % Assuming free space wavelength (lambda) is defined elsewhere
k_clad = n_clad * sqrt(2*pi/lambda - n_core^2);

% Calculate x and y coordinates of the ray path in core
x_core = r_core .* cos(theta);
y_core = r_core .* sin(theta);

% Apply Snell's Law at core-cladding interface
eta_x = k_core * cos(theta);
eta_y = sqrt(k_core^2 - k_clad^2);

% Calculate total distance traveled in core (assuming straight path)
distance_core = core_radius / cos(theta);

% Plot the fiber structure and ray path
figure;
hold on;

% Plot core
plot(r_core, n_profile(1:n_points_core), 'b-', 'LineWidth', 2);

% Plot cladding
plot(r_clad, n_profile(n_points_core + 1:end), 'r-', 'LineWidth', 2);

% Plot ray path in core
plot(x_core(1:floor(distance_core)), y_core(1:floor(distance_core)), 'g-', 'LineWidth', 1);

% Label axes
xlabel('Radius (µm)');
ylabel('Refractive Index');
title('Step Index Fiber with Meridional Ray');

% Adjust axis limits as needed
xlim([-core_radius - 5, core_radius + 25]);
ylim([min(n_profile) - 0.01, max(n_profile) + 0.01]);

legend('Core', 'Cladding', 'Meridional Ray');
hold off;
