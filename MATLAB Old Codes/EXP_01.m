% 1.	Calculate for Step Index Fibers (using MATLAB):
% (a) Numerical Aperture (NA)
% (b) Acceptance Angle
% (c) Solid Acceptance Angle
% (d) Propagation constant


clc;
clear;
close all;

%Inputs....
n1 = 1.46;    %Core Refractive Index
n2 = 1.44;   %Cladding Refractive Index
delta = 0.01;   %Relative Refractive Index Difference
lamda = 0.85e-6;    %Operating Wavelength

%(a) Calculate Numerical Aperture(NA) for Step Index Fiber........
% NA = sqrt(n1^2 - n2^2);
NA = n1*sqrt(2*delta);
disp('Numerical Aperture (NA): ')
disp(NA);
% fprintf("Numerical Aperture: %.2f\n", NA);

%(b) Calculate Acceptance Angle (in radians)
theta_a = asin(NA);
disp('Acceptance Angle (radians):');
disp(theta_a);

%(c) Solid Acceptance Angle.....
sa_angle = pi * NA^2;
disp('Solid Acceptance Angle(radians): ');
disp(sa_angle);

%(d) Propagation Constant.........
p_constant = (2*pi*n1*cos(theta_a))/lamda;      %For z-direction beta = beta_z
disp('Propagation Constant: ');
disp(p_constant);

