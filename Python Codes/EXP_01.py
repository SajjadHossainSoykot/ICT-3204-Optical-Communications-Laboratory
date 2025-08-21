import numpy as np
import matplotlib.pyplot as plt

# ---------------- Fiber Parameters ----------------
n1 = 1.48               # Core refractive index
n2 = 1.46               # Cladding refractive index
a = 4.1e-6              # Core radius in meters
lambda_range = np.linspace(0.8e-6, 1.6e-6, 500)  # Wavelength range in meters
c = 3e8                 # Speed of light (m/s)

# ---------------- Fundamental Calculations ----------------

# Numerical Aperture (NA)
NA = np.sqrt(n1**2 - n2**2)

# V-number as a function of wavelength
V = (2 * np.pi * a / lambda_range) * NA

# Normalized propagation constant 'b' (Gloge's approximation)
b = (1.1428 - 0.996 / V)**2
b[V <= 1.5] = 0  # Valid only for V > 1.5

# Effective refractive index (neff)
neff = np.sqrt(n2**2 + b * (n1**2 - n2**2))

# Propagation constant (beta)
beta = (2 * np.pi / lambda_range) * neff

# Cutoff wavelength for LP11 mode
V_cutoff = 2.405
lambda_c = (2 * np.pi * a * NA) / V_cutoff

# ---------------- Display Results ----------------
print(f"Numerical Aperture (NA)  : {NA:.4f}")
print(f"Cutoff Wavelength (λc)   : {lambda_c:.4e} meters ({lambda_c*1e9:.1f} nm)\n")

print(f"{'Wavelength (nm)':>15} {'V-number':>12} {'Propagation Constant β (rad/m)':>30}")
print("-" * 60)
for i in range(0, len(lambda_range), 50):  # Print every 50th value
    print(f"{lambda_range[i]*1e9:15.2f} {V[i]:12.4f} {beta[i]:30.4e}")

# ---------------- Plot β vs V-number ----------------
plt.figure(figsize=(8,5))
plt.plot(V, beta, 'b-', linewidth=2)
plt.xlabel('V-number')
plt.ylabel('Propagation Constant β (rad/m)')
plt.title('Propagation Constant β vs V-number')
plt.grid(True)
plt.show()

# ---------------- Plot Wavelength vs V-number ----------------
plt.figure(figsize=(8,5))
plt.plot(lambda_range*1e9, V, 'r-', linewidth=2)
plt.xlabel('Wavelength (nm)')
plt.ylabel('V-number')
plt.title('Wavelength vs V-number')
plt.grid(True)
plt.show()
