% Calculate the Intrinsic Absorption loss for silica fibers and plot a graph with wavelength (using MATLAB)

% Consider two silica ﬁbers that are doped with 6 percent and 18 percent mole fractions of GeO2, respectively. 
% Compare the ultraviolet absorptions at wavelengths of 0.7 mm and 1.3 mm

clc;
clear;
close all;

% Fiber Parameters
x1 = 0.06; % mole fraction of GeO2 for fiber 1
x2 = 0.18; % mole fraction of GeO2 for fiber 2
lambda = [0.7, 1.3]; % wavelengths in mm

% Calculate Intrinsic Absorption Loss
alpha_uv1 = (154.2*x1./(46.6*x1+60))*1e-2.*exp(4.63./lambda);
alpha_uv2 = (154.2*x1./(46.6*x1+60))*1e-2.*exp(4.63./lambda);
alpha_uv3 = (154.2*x2./(46.6*x2+60))*1e-2.*exp(4.63./lambda);
alpha_uv4 = (154.2*x2./(46.6*x2+60))*1e-2.*exp(4.63./lambda);

%Display results...
disp("Absorption losses:");
disp(alpha_uv1);

% Plotting
figure;
plot(lambda, alpha_uv1, '-o', 'DisplayName', 'x = 0.06, \lambda = 0.7 mm');
hold on;
plot(lambda, alpha_uv2, '-o', 'DisplayName', 'x = 0.06, \lambda = 1.3 mm');
plot(lambda, alpha_uv3, '-o', 'DisplayName', 'x = 0.18, \lambda = 0.7 mm');
plot(lambda, alpha_uv4, '-o', 'DisplayName', 'x = 0.18, \lambda = 1.3 mm');
xlabel('Wavelength (mm)');
ylabel('Intrinsic Absorption Loss');
title('Intrinsic Absorption Loss for Silica Fibers');
legend('Location', 'best');
grid on;
