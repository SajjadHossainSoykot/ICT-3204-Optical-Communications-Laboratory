import numpy as np
import matplotlib.pyplot as plt

# ================== Fiber Parameters ==================
n1_0 = 1.5            # Peak refractive index at the core center
n2 = 1.48             # Cladding refractive index
a = 25e-6             # Core radius (25 µm)
Delta = (n1_0 - n2) / n1_0  # Relative index difference

r = np.linspace(0, a, 500)  # Radial positions from core center to edge

# Profile parameters (g values)
g_values = [1, 2, 10]  # Triangular, parabolic, near step-index

# ================== Create Figure with Subplots ==================
fig, (ax1, ax2) = plt.subplots(2, 1, figsize=(8, 8))
fig.suptitle('Graded Index Fiber Profiles', fontsize=14)

ax1.set_title('a) Acceptance Angle θ_a(r) vs. Radius')
ax1.set_xlabel('Radius r (µm)')
ax1.set_ylabel('θ_a (degrees)')
ax1.grid(True)

ax2.set_title('b) Core Refractive Index n₁(r) vs. Radius')
ax2.set_xlabel('Radius r (µm)')
ax2.set_ylabel('Refractive Index, n₁(r)')
ax2.grid(True)

# ================== Loop Over Different g Values ==================
for g in g_values:
    # Core refractive index profile
    n1_r = n1_0 * np.sqrt(1 - 2 * Delta * (r / a)**g)
    
    # Numerical Aperture profile
    NA_r = np.sqrt(np.maximum(n1_r**2 - n2**2, 0))  # Clamp negatives to zero
    
    # Acceptance angle profile (degrees)
    theta_a = np.degrees(np.arcsin(np.minimum(NA_r, 1)))  # Clamp NA ≤ 1
    
    # Plot results
    ax1.plot(r*1e6, theta_a, linewidth=2, label=f'g = {g}')
    ax2.plot(r*1e6, n1_r, linewidth=2, label=f'g = {g}')

# ================== Add Legends ==================
ax1.legend(loc='best')
ax2.legend(loc='best')

plt.tight_layout(rect=[0, 0, 1, 0.96])  # Adjust for suptitle
plt.show()
