import numpy as np
import matplotlib.pyplot as plt

# ================== Wavelength Range & Constants ==================
lambda_range = np.linspace(0.4, 2.0, 500)  # Wavelength in µm

# Approximate constants for silica fibers
A = 0.8       # Absorption coefficient constant
lambda0 = 1.1 # Reference wavelength (µm)
B = 0.003     # Rayleigh scattering constant

# ================== Loss Calculations ==================
# Absorption Loss (dB/km)
alpha_a = A * np.exp(-lambda_range / lambda0)

# Rayleigh Scattering Loss (dB/km)
alpha_s = B / (lambda_range**4)

# Total Loss (dB/km)
alpha_total = alpha_a + alpha_s

# ================== Plotting ==================
plt.figure(figsize=(8,5))
plt.plot(lambda_range, alpha_a, 'b--', linewidth=1.5, label='Absorption Loss')
plt.plot(lambda_range, alpha_s, 'r--', linewidth=1.5, label='Scattering Loss')
plt.plot(lambda_range, alpha_total, 'k-', linewidth=2, label='Total Loss')

plt.xlabel('Wavelength (µm)', fontsize=12)
plt.ylabel('Loss (dB/km)', fontsize=12)
plt.title('Loss vs. Wavelength for Silica Optical Fiber', fontsize=14)
plt.legend(loc='upper right')  # Corrected from 'northeast'
plt.grid(True)
plt.tight_layout()
plt.show()


# ================== Display Results ==================
print(f"{'Wavelength (µm)':>15} {'Absorption (dB/km)':>20} {'Scattering (dB/km)':>20} {'Total Loss (dB/km)':>20}")
print('-'*80)

for i in range(0, len(lambda_range), 25):
    print(f"{lambda_range[i]:15.3f} {alpha_a[i]:20.4f} {alpha_s[i]:20.4f} {alpha_total[i]:20.4f}")
