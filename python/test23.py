import random, subprocess
import numpy as np

N, fs, fc, beta = 23, 48000, 7500, 3.4

m = np.arange(N) - (N - 1) / 2
h = np.sinc(2 * fc / fs * m) * np.kaiser(N, beta)
h = h / h.sum()
h = [int(v) for v in np.round(h * 32768)]

def model(x):
    taps, out = [0] * N, []
    for s in x:
        taps = [s] + taps[:-1]
        y = (sum(p * q for p, q in zip(h, taps)) + 16384) >> 15
        out.append(max(-32768, min(32767, y)))
    return out

def rtl(x):
    with open("h.txt", "w") as f: f.write("\n".join(map(str, h)) + "\n")
    with open("input.txt", "w") as f: f.write("\n".join(map(str, x)) + "\n")
    subprocess.run("vvp t23.out", shell=True, check=True)
    return [int(v) for v in open("rtl_out.txt").read().split()]

subprocess.run("iverilog -g2012 -o t23.out delay_line.sv mac_sym.sv round_sat.sv fir_top.sv tb23.sv", shell=True, check=True)

def tone(f):
    return [int(round(10000 * np.sin(2 * np.pi * f * n / fs))) for n in range(480)]

random.seed(1)
tests = {
    "impulse": [32767] + [0] * 30,
    "random": [random.randint(-32768, 32767) for _ in range(2000)],
    "1 kHz tone": tone(1000),
    "12 kHz tone": tone(12000),
}
for name, x in tests.items():
    r, e = rtl(x), model(x)
    bad = sum(a != b for a, b in zip(r, e)) + abs(len(r) - len(e))
    print(f"{name}: samples={len(e)} mismatches={bad}")
    if "tone" in name:
        print("   input peak 10000, output peak after settling:", max(abs(v) for v in r[N:]))
    if name == "impulse":
        print("   output at centre tap:", r[11])
