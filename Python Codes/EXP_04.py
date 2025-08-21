import numpy as np
import matplotlib.pyplot as plt

# ================== Fiber Parameters ==================
# Graded-Index Fiber (Parabolic Profile, g=2)
n1 = 1.48                  # Core center refractive index (peak)
n2 = 1.46                  # Cladding refractive index
a = 25e-6                  # Core radius (meters)
g = 2                      # Profile parameter (2 for parabolic profile)
lambda_range = np.linspace(1.2e-6, 1.6e-6, 200)  # Wavelength range (meters)
c = 3e8                     # Speed of light (m/s)

# ================== (a) Acceptance Angle ==================
NA = np.sqrt(n1**2 - n2**2)           # Maximum Numerical Aperture at r=0
theta_a = np.degrees(np.arcsin(NA))   # Maximum acceptance angle (degrees)

print('Graded-Index Fiber Analysis:')
print(f'Maximum Numerical Aperture (NA)      = {NA:.4f}')
print(f'Maximum Acceptance Angle (theta_a)   = {theta_a:.4f} degrees\n')

# ================== (b) Waveguide Dispersion ==================
# Normalized frequency
V = (2 * np.pi * a / lambda_range) * NA

# Normalized propagation constant (approximation for g=2 GRIN fiber)
b = 1 - (2 / V)
b[b < 0] = 0  # Avoid negative values

# Effective refractive index
neff = n2 + b * (n1 - n2)

# Propagation constant beta
beta = (2 * np.pi / lambda_range) * neff

# Second derivative of beta w.r.t wavelength
dbeta = np.gradient(beta, lambda_range)
d2beta = np.gradient(dbeta, lambda_range)

# Waveguide dispersion in base units (s/m^2)
Dw = -(lambda_range / c) * d2beta

# Convert to ps/(nm·km)
Dw_ps = Dw * 1e6

# Display value at λ = 1.55 µm
lambda_given = 1.55e-6
idx = np.argmin(np.abs(lambda_range - lambda_given))
print(f'Waveguide Dispersion at {lambda_given*1e6:.2f} µm = {Dw_ps[idx]:.6f} ps/(nm·km)')

# ================== Plotting ==================
plt.figure(figsize=(8,5))
plt.plot(lambda_range*1e6, Dw_ps, 'r-', linewidth=1.5)
plt.xlabel('Wavelength (µm)')
plt.ylabel('Waveguide Dispersion (ps/(nm·km))')
plt.title('Waveguide Dispersion vs Wavelength (Graded Index Fiber)')
plt.grid(True)
plt.tight_layout()
plt.show()
