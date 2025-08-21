clc;
clear;
close all;
%%=====Given parameter=======

n1=1.48; % Core refractive index
n2=1.46; %Cladding refractive index
a=4.5e-6;% Core radius (m)
lambda = linspace(0.8e-6,1.6e-6,500);% Wavelength range
%% ===== a) CALCULATIONS ====

% Numerical Aperture
NA = sqrt(n1^2-n2^2);
V = (2*pi*a./lambda).*NA;
b = 1-(2.405./V).^2;
b(b < 0) = 0; % b cannot be negative
neff = sqrt(n2^2+b.*(n1^2-n2^2));
% Propagation Constant (rad/m)
beta = (2*pi./lambda).*neff;
cutoff_V = 2.405;
cutoff_lambda = (2*pi*a./cutoff_V).*NA;

%%Display 
fprintf(' Numerical aperture(NA): %.4f\n',NA);
fprintf(' Cutoff wavelength: %.4f',cutoff_lambda*1e9);
%%ploting
subplot(1,2,1);
plot(V,beta,'LineWidth',2);
xlabel(' V number');
ylabel(' Propagation constant (\beta)');
title('Propagation constant vs V number for step index fiber');
grid on;

subplot(1,2,2);
plot(lambda*1e9,V,'LineWidth',2);
xlabel(' Wavelength(\lambda)(nm)');
ylabel(' V number');
title(' V number VS Wavelength(\lambda) for step index fiber');
grid on;