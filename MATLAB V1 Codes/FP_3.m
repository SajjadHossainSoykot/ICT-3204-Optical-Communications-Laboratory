clc;
clear;
close all;
%%=====Given parameter=======

n1=1.48; % Core refractive index
n2=1.46; %Cladding refractive index
a=4.5e-6;% Core radius (m)
lambda = linspace(1.2e-6,1.6e-6,200);% Wavelength range
c=3e8;

%% ===== a) CALCULATIONS ====

% Numerical Aperture
NA = sqrt(n1^2-n2^2);
% Acceptance angle theta_a
theta_a = asind(NA);
% V-number
V = (2*pi*a./lambda).*NA;
b = 1-(2.405./V).^2;
b(b < 0) = 0; % b cannot be negative
neff = sqrt(n2^2+b.*(n1^2-n2^2));
% Propagation Constant (rad/m)
beta = (2*pi./lambda).*neff;
d2beta_dlambda2 = gradient(gradient(beta,lambda),lambda);

%Calculate the waveguide dispersion 
Dw = (-lambda./c).*d2beta_dlambda2;
Dw_ps = Dw*1e6;

%%Display 
fprintf('  Acceptance angle: %.2fdegrees\n',theta_a);

%%ploting
plot(lambda*1e9,Dw_ps,'LineWidth',2);
xlabel('Wavelength(\lambda)');
ylabel('Waveguide Dispersion (ps/nm.km)');
title('Waveguide Dispersion vs Wavelength for step index fiber');
grid on;
