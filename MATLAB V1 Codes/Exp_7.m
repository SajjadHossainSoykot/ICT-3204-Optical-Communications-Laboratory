%%Exp-7. For Silica Fibers, calculate the total loss and plot a graph for loss vs wavelength(?).

clc;clear; close all;
%FIber parameter
n= 1.46;    %core index
T_f= 1400;  %Fictive temperature in K
Beta_c= 7e-11;  %Isothermal compressibility at fictive temperature
p=0.286; %Photoelastic coefficient
k= 1.38e-23;    %Boltzmann constant

%wavelength range for plot
lambda_range= linspace(0.3e-6, 1.6e-6, 100);

%Calculate Rayleigh Scattering Coefficient 
gamma_r= (8*(pi^3)*(n.^8)*(p^2)* Beta_c * k * T_f)./ (3*lambda_range .^4);

%Calculate transmission loss factor per kilometer
L=1000;
X_i= exp(-gamma_r * L);
attenuation_rayleigh= 10 * log10(1./X_i);

lambda_um=lambda_range*1e6; %convert to micrometers

% --- UV Absorption Loss (short wavelength loss, exponential rise below 0.5 ?m) ---
alpha_uv = 5 * exp(-(lambda_um - 0.3)/0.05); % empirical model

% --- IR Absorption Loss (long wavelength loss, exponential rise above 1.5 ?m) ---
alpha_ir = 0.8 * exp((lambda_um - 1.5)/0.2); % empirical model


 % Total fiber loss
alpha_total = attenuation_rayleigh + alpha_uv + alpha_ir;
 
figure;

plot(lambda_um, alpha_total, 'b', 'LineWidth', 2);
hold on;
%Plot Attenuation vs Wavelength (optional)

plot(lambda_um, attenuation_rayleigh, 'r--', 'LineWidth', 1); 

plot(lambda_um,  alpha_uv, 'g--', 'LineWidth', 1.5);
plot(lambda_um,  alpha_ir, 'k--', 'LineWidth', 1.5);
grid on;

xlabel('Wavelength (\mum)');
ylabel('Loss (dB/km)');
ylim([0 10]);
xlim([0.3 2]);
title('Silica Fiber Loss vs Wavelength');
legend('Total Loss', 'Rayleigh Loss', ' UV Absorption Loss','IR Absorption Loss');