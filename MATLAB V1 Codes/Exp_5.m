clear; clc;
close all;
n1 = 1.48;          % core index
Delta = 0.01;       % relative index difference
a = 25e-6;          % core radius (meters)
n2 = n1 * sqrt(1 - 2*Delta); % cladding index

r = linspace(0,a,1000);    % ra 
r_um = r*1e6;              % convert to micrometers
g_list = [1,2,10];         % profile parameters

figure;
subplot(1,2,1);
hold on; grid on;
title('Acceptance angle vs radius');
xlabel('Radius (\mum)'); ylabel('\theta_a (degrees)');


subplot(1,2,2);
hold on; grid on;
title('Core index vs radius');
xlabel('Radius (\mum)'); ylabel('n(r)');

for g = g_list
    % Corrected formula
    n_r = n1 * sqrt(1 - 2*Delta*(r/a).^g);  % index profile
    NA = sqrt(n_r.^2 - n2^2);               % local numerical aperture
    theta = asind(NA);                      % acceptance angle in degrees
    
    subplot(1,2,1);
    plot(r_um,theta,'LineWidth',1.5);
    
    subplot(1,2,2);
    plot(r_um,n_r,'LineWidth',1.5);
end

subplot(1,2,1); legend('g=1','g=2','g=10');
subplot(1,2,2); legend('g=1','g=2','g=10');