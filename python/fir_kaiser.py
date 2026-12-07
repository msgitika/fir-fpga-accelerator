import numpy as np
import matplotlib.pyplot as plt
from scipy.signal import firwin, freqz

fs = 48000      # sampling frequency (Hz)
fc = 7500       # cutoff (Hz)
beta = 3.4      # Kaiser shape parameter

def design(N):
    n = np.arange(N)
    M = (N - 1) / 2
    h = (2*fc/fs) * np.sinc((2*fc/fs) * (n - M))
    h = h * np.kaiser(N, beta)
    return h / h.sum()              # normalise last: DC gain = 1

# Compare different tap counts
for N in [5, 23, 101]:
    h = design(N)
    ref = firwin(N, fc, window=('kaiser', beta), fs=fs)
    print(N, "max difference from firwin:", np.max(np.abs(h - ref)))
    f, H = freqz(h, worN=4096, fs=fs)
    mag = 20*np.log10(np.maximum(np.abs(H), 1e-6))
    print("   worst stopband gain (dB):", mag[f >= 10000].max())
    plt.plot(f, mag, label=f"N={N}")

plt.axvline(5000, ls='--', c='gray')
plt.axvline(10000, ls='--', c='gray')
plt.axhline(-40, ls=':', c='red')
plt.ylim(-80, 5)
plt.xlabel("Frequency (Hz)"); plt.ylabel("Magnitude (dB)")
plt.legend(); plt.grid(True)
plt.savefig("response.png", dpi=150)
plt.show()

# Final filter: step response and export
h23 = design(23)
step = np.cumsum(h23)
plt.stem(step)
plt.xlabel("n"); plt.ylabel("Step response")
plt.show()

np.savetxt("coeffs.txt", h23, fmt="%.10f")
print("sum:", h23.sum(), "final step value:", step[-1])

