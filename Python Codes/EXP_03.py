import numpy as np
import matplotlib.pyplot as plt

# ================== Fiber Parameters ==================
# Step-Index Fiber
n1 = 1.48                 # Core refractive index
n2 = 1.46                 # Cladding refractive index
a = 4.5e-6                # Core radius (meters)
lambda_range = np.linspace(1.2e-6, 1.6e-6, 200)  # Wavelength range (meters)
c = 3e8                   # Speed of light (m/s)

# ================== (a) Acceptance Angle ==================
NA = np.sqrt(n1**2 - n2**2)          # Numerical Aperture
theta_a = np.degrees(np.arcsin(NA))  # Acceptance angle in degrees

print('Step-Index Fiber Analysis:')
print(f'Numerical Aperture (NA)         = {NA:.4f}')
print(f'Acceptance Angle (theta_a)      = {theta_a:.4f} degrees\n')

# ================== (b) Waveguide Dispersion ==================
# Normalized frequency
V = (2 * np.pi * a / lambda_range) * NA

# Normalized propagation constant (Gloge formula for LP01 mode)
b = (1.1428 - 0.996 / V)**2
b[V <= 1.5] = 0  # Valid only for V > 1.5

# Effective refractive index
neff = np.sqrt(n2**2 + b * (n1**2 - n2**2))

# Second derivative of neff with respect to wavelength
dneff = np.gradient(neff, lambda_range)
d2neff = np.gradient(dneff, lambda_range)

# Waveguide dispersion in s/m^2
Dw = -(lambda_range / c) * d2neff

# Convert to ps/(nm·km)
Dw_ps = Dw * 1e6

# Display waveguide dispersion at λ = 1.55 µm
lambda_given = 1.55e-6
idx = np.argmin(np.abs(lambda_range - lambda_given))
print(f'Waveguide Dispersion at {lambda_given*1e6:.2f} µm = {Dw_ps[idx]:.6f} ps/(nm·km)')

# ================== Plotting ==================
plt.figure(figsize=(8,5))
plt.plot(lambda_range*1e6, Dw_ps, 'b-', linewidth=1.5)
plt.xlabel('Wavelength (µm)')
plt.ylabel('Waveguide Dispersion (ps/(nm·km))')
plt.title('Waveguide Dispersion vs Wavelength (Step Index Fiber)')
plt.grid(True)
plt.tight_layout()
plt.show()
