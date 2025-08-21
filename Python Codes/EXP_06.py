import numpy as np
import matplotlib.pyplot as plt

# ================== Constants & Sellmeier Coefficients ==================
lambda_range = np.linspace(0.3e-6, 2e-6, 1000)  # Wavelength range (meters)
c = 2.998e8                                    # Speed of light (m/s)

# Sellmeier coefficients for fused silica
B1, B2, B3 = 0.6961663, 0.4079426, 0.8974794
C1 = (0.0684043e-6)**2
C2 = (0.1162414e-6)**2
C3 = (9.896161e-6)**2

# ================== (a) Refractive Index vs Wavelength ==================
n = np.sqrt(
    1 + 
    (B1 * lambda_range**2) / (lambda_range**2 - C1) +
    (B2 * lambda_range**2) / (lambda_range**2 - C2) +
    (B3 * lambda_range**2) / (lambda_range**2 - C3)
)

# ================== (b) Material Dispersion ==================
# Second derivative of refractive index w.r.t wavelength
dn = np.gradient(n, lambda_range)
d2n_dlambda2 = np.gradient(dn, lambda_range)

# Material dispersion in s/m^2
Dm_SI = -(lambda_range / c) * d2n_dlambda2

# Convert to ps/(nm·km)
Dm_ps = Dm_SI * 1e6

# ================== Plotting ==================
fig, (ax1, ax2) = plt.subplots(2, 1, figsize=(8, 8))
fig.suptitle('Pure Silica Fiber Properties', fontsize=14)

# Subplot (a): Refractive Index
ax1.plot(lambda_range*1e6, n, 'b', linewidth=2)
ax1.set_xlim([0.3, 2])
ax1.set_xlabel('Wavelength λ (µm)')
ax1.set_ylabel('Refractive Index n')
ax1.set_title('a) Refractive Index vs. Wavelength')
ax1.grid(True)

# Subplot (b): Material Dispersion
ax2.plot(lambda_range*1e6, Dm_ps, 'r', linewidth=2)
ax2.set_xlim([0.3, 2])
ax2.set_ylim([-200, 100])  # Focused range for visibility
ax2.set_xlabel('Wavelength λ (µm)')
ax2.set_ylabel('Material Dispersion Dm (ps/(nm·km))')
ax2.set_title('b) Material Dispersion vs. Wavelength')
ax2.axhline(0, color='k', linestyle='--')  # Zero-dispersion reference line
ax2.grid(True)

plt.tight_layout(rect=[0, 0, 1, 0.96])
plt.show()
