import numpy as np
import matplotlib.pyplot as plt

# ================== Fiber Parameters ==================
# Graded Index Fiber (Parabolic Profile, g=2)
n1 = 1.48               # Peak core refractive index at the center
n2 = 1.46               # Cladding refractive index
a = 25e-6               # Core radius (meters)
g = 2                   # Profile parameter (2 for parabolic profile)
lambda_range = np.linspace(0.8e-6, 1.6e-6, 500)  # Wavelength range (meters)

# ================== (a) Fundamental Calculations ==================
# Numerical Aperture (NA)
NA = np.sqrt(n1**2 - n2**2)

# V-number (Normalized frequency)
V = (2 * np.pi * a / lambda_range) * NA

# Normalized propagation constant 'b' for GRIN fiber
# Using standard approximation for parabolic profile
b = 1 - (2 / V)
b[b < 0] = 0  # b cannot be negative

# Effective refractive index (neff) from normalized constant
neff = n2 + b * (n1 - n2)

# Propagation constant beta
beta = (2 * np.pi / lambda_range) * neff

# ================== Cutoff Wavelength ==================
# V-number cutoff for LP11 mode in parabolic GRIN fiber
V_cutoff = 3.518

# Cutoff wavelength
lambda_c = (2 * np.pi * a * NA) / V_cutoff

# ================== Display Results ==================
print('Graded Index Fiber Analysis:')
print(f"Numerical Aperture (NA): {NA:.4f}")
print(f"Cutoff Wavelength (λc): {lambda_c:.4e} meters ({lambda_c*1e9:.1f} nm)\n")

print(" Wavelength(nm)  V-Number    Propagation Constant β (rad/m)")
print('-------------------------------------------------------------------')

# Print sample values every 50th wavelength
for i in range(0, len(lambda_range), 50):
    print(f"{lambda_range[i]*1e9:10.2f}     {V[i]:8.4f}     {beta[i]:15.4e}")

# ================== Plotting ==================
# Plot 1: Propagation Constant vs V-number
plt.figure(figsize=(8,5))
plt.plot(V, beta, 'b-', linewidth=2)
plt.xlabel('V-number')
plt.ylabel('Propagation Constant β (rad/m)')
plt.title('Propagation Constant vs V-number (Graded Index Fiber)')
plt.grid(True)
plt.tight_layout()
plt.show()

# Plot 2: Wavelength vs V-number
plt.figure(figsize=(8,5))
plt.plot(lambda_range*1e9, V, 'r-', linewidth=2)
plt.xlabel('Wavelength (nm)')
plt.ylabel('V-number')
plt.title('Wavelength vs V-number (Graded Index Fiber)')
plt.grid(True)
plt.tight_layout()
plt.show()
