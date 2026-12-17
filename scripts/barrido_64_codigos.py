#!/home/villa/postlayout/venv/bin/python3
import re
import json
import shutil
import subprocess
from concurrent.futures import ProcessPoolExecutor
import numpy as np
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt

with open("/home/villa/.xschem/simulations/tb_adc_6bits.spice") as f:
    BASE_NET = f.read()

# 256 test voltages spanning 0.367 V to 1.387 V (step = 4.0 mV ≈ 0.256 LSB), split into 8 chunks of 32 cycles
V_START = 0.367
V_STEP = 0.004  # 4 mV -> 256 points cover 0.367 V to 1.387 V
N_TOTAL = 256
N_WORKERS = 8
CHUNK = N_TOTAL // N_WORKERS  # 32 cycles per worker (+1 warmup cycle = 33.5 us)

def run_chunk(w_idx):
    v_list = [V_START + (w_idx * CHUNK + i) * V_STEP for i in range(CHUNK)]
    # Build PWL: cycle 0 (0..1u) is warmup at v_list[0], then cycles 1..32 hold v_list[0..31]
    pwl_pts = [f"0u {v_list[0]:.5f}", f"0.99u {v_list[0]:.5f}"]
    for i, vv in enumerate(v_list):
        t0 = i + 1
        pwl_pts.append(f"{t0}u {vv:.5f}")
        pwl_pts.append(f"{t0 + 0.99:.2f}u {vv:.5f}")
    t_end = CHUNK + 1.5
    pwl_pts.append(f"{t_end:.1f}u {v_list[-1]:.5f}")
    pwl_str = "PWL(" + " ".join(pwl_pts) + ")"

    net = re.sub(r"Vin_src\s+Vin\s+GND\s+PWL\([^)]*\)", f"Vin_src Vin GND {pwl_str}", BASE_NET)
    # Build meas commands for each of the 32 cycles (output valid at t = (i + 2.2)u)
    meas_lines = []
    echo_vars = []
    for i in range(CHUNK):
        t_meas = i + 2.2
        meas_lines.append(f"  meas tran c{i} FIND code6 AT={t_meas:.2f}u")
        echo_vars.append(f"$&c{i}")

    ctrl = f""".temp 27
.control
  set num_threads=1
  save v(vin) v(d5) v(d4) v(d3) v(d2) v(d1) v(d0)
  tran 10n {t_end:.1f}u
  let code6 = (32*v(d5) + 16*v(d4) + 8*v(d3) + 4*v(d2) + 2*v(d1) + v(d0))/1.8
{chr(10).join(meas_lines)}
  echo "CHUNK_{w_idx} {' '.join(echo_vars)}"
  quit
.endc
"""
    net = re.sub(r"\.control.*?\.endc", ctrl, net, flags=re.S)
    sp = f"/tmp/adc6_ramp_w{w_idx}.spice"
    with open(sp, "w") as f:
        f.write(net)
    res = subprocess.run(["ngspice", "-b", sp], cwd="/home/villa/Cmos/adc_6bits", capture_output=True, text=True)
    for line in res.stdout.splitlines():
        if line.startswith(f"CHUNK_{w_idx}"):
            vals = [int(round(float(x))) for x in line.split()[1:]]
            return list(zip(v_list, vals))
    raise RuntimeError(f"Worker {w_idx} failed:\n{res.stderr}\n{res.stdout[-500:]}")

if __name__ == "__main__":
    print(f"Launching 256-point 6-bit ramp sweep ({V_START:.3f} V to {V_START+(N_TOTAL-1)*V_STEP:.3f} V, step {V_STEP*1e3:.1f} mV) across {N_WORKERS} workers...")
    with ProcessPoolExecutor(max_workers=N_WORKERS) as ex:
        chunks = list(ex.map(run_chunk, range(N_WORKERS)))

    pairs = [p for ch in chunks for p in ch]
    vins = np.array([p[0] for p in pairs])
    codes = np.array([p[1] for p in pairs])

    unique_codes = sorted(set(codes.tolist()))
    missing = [k for k in range(64) if k not in unique_codes]
    diffs = np.diff(codes)
    non_mono_idx = np.where(diffs < 0)[0]

    # Estimate transition voltages Vt[k] for k = 1..63 (first index where code >= k)
    vt = {}
    for k in range(1, 64):
        idx = np.where(codes >= k)[0]
        if len(idx) > 0 and idx[0] > 0:
            # midpoint between last sample < k and first sample >= k
            vt[k] = 0.5 * (vins[idx[0] - 1] + vins[idx[0]])

    lsb_ideal = 1.0 / 64.0  # 15.625 mV
    ks = sorted(vt.keys())
    vt_arr = np.array([vt[k] for k in ks])
    vt_ideal = 0.375 + np.array(ks) * lsb_ideal
    # Endpoint fit LSB
    lsb_ep = (vt_arr[-1] - vt_arr[0]) / (ks[-1] - ks[0])
    steps = np.diff(vt_arr)
    dnl = (steps - lsb_ep) / lsb_ep
    inl = (vt_arr - (vt_arr[0] + (np.array(ks) - ks[0]) * lsb_ep)) / lsb_ep
    # Ideal-referenced INL (includes offset/gain)
    inl_abs = (vt_arr - vt_ideal) / lsb_ideal

    summary = {
        "n_samples": len(vins),
        "v_step_mV": V_STEP * 1e3,
        "codes_found": len(unique_codes),
        "missing_codes": missing,
        "non_monotonic_steps": int(len(non_mono_idx)),
        "lsb_ideal_mV": lsb_ideal * 1e3,
        "lsb_endpoint_mV": float(lsb_ep * 1e3),
        "dnl_max_LSB": float(np.max(np.abs(dnl))),
        "dnl_min_LSB": float(np.min(dnl)),
        "dnl_pos_max_LSB": float(np.max(dnl)),
        "inl_max_LSB": float(np.max(np.abs(inl))),
        "inl_abs_max_LSB": float(np.max(np.abs(inl_abs))),
        "mean_offset_mV": float(np.mean(vt_arr - vt_ideal) * 1e3)
    }
    with open("/tmp/adc6_ramp_summary.json", "w") as f:
        json.dump(summary, f, indent=2)

    print("SUMMARY:", json.dumps(summary, indent=2))

    # Plot 3-panel figure
    fig, axes = plt.subplots(3, 1, figsize=(11.0, 9.2), dpi=160)
    fig.patch.set_facecolor("white")
    fig.suptitle("Barrido Completo de 64 Códigos — ADC Two-Step Flash 6-Bit (SKY130, tt, 27 °C, fs = 1 MHz)",
                 fontsize=12.5, fontweight="bold", color="#0f172a", y=0.975)

    # Panel 1: Transfer curve
    ax = axes[0]
    v_id_line = np.linspace(0.375, 1.375, 200)
    ax.plot(v_id_line, (v_id_line - 0.375) * 64, "--", color="#64748b", linewidth=1.3, label="Recta Ideal 6-Bit (0.375 V a 1.375 V)")
    ax.step(vins, codes, where="post", color="#2563eb", linewidth=1.8,
            label=f"ADC 6-Bit Simulado ({len(unique_codes)}/64 códigos, Faltantes={len(missing)}, No-Monot.={len(non_mono_idx)})")
    ax.set_xlabel("Voltaje de Entrada Vin (V)")
    ax.set_ylabel("Código Digital D[5:0]")
    ax.set_title("1. Curva de Transferencia Completa de 6 Bits (0 a 63)", fontweight="bold", fontsize=9.5)
    ax.set_xlim(0.36, 1.39)
    ax.set_ylim(-2, 66)
    ax.grid(True, alpha=0.35, linestyle="--")
    ax.legend(loc="upper left", fontsize=8.0)

    # Panel 2: DNL
    ax = axes[1]
    k_dnl = ks[:-1]
    ax.bar(k_dnl, dnl, color="#16a34a", width=0.75, alpha=0.85, label=f"DNL (Máx |DNL| = {summary['dnl_max_LSB']:.2f} LSB)")
    ax.axhline(0.5, color="#dc2626", linestyle="--", linewidth=1.0, label="Referencia ±0.5 LSB")
    ax.axhline(-0.5, color="#dc2626", linestyle="--", linewidth=1.0)
    ax.axhline(-1.0, color="#991b1b", linestyle=":", linewidth=1.1, label="Límite Código Faltante (-1.0 LSB)")
    ax.set_xlabel("Código Digital (1 a 62)")
    ax.set_ylabel("DNL (LSB)")
    ax.set_title("2. No Linealidad Diferencial — DNL (Resolución de barrido = ±0.13 LSB)", fontweight="bold", fontsize=9.5)
    ax.set_xlim(0, 64)
    ax.set_ylim(-1.1, 1.1)
    ax.grid(True, alpha=0.35, linestyle="--")
    ax.legend(loc="upper right", fontsize=7.8)

    # Panel 3: INL
    ax = axes[2]
    ax.plot(ks, inl, "o-", color="#7c3aed", linewidth=1.5, markersize=3.5,
            label=f"INL (Endpoint, Máx |INL| = {summary['inl_max_LSB']:.2f} LSB, LSB medio = {summary['lsb_endpoint_mV']:.2f} mV)")
    ax.axhline(0.5, color="#dc2626", linestyle="--", linewidth=1.0, label="Referencia ±0.5 LSB")
    ax.axhline(-0.5, color="#dc2626", linestyle="--", linewidth=1.0)
    ax.set_xlabel("Transición de Código (1 a 63)")
    ax.set_ylabel("INL (LSB)")
    ax.set_title("3. No Linealidad Integral — INL (Desviación acumulada respecto a la recta ideal)", fontweight="bold", fontsize=9.5)
    ax.set_xlim(0, 64)
    ax.set_ylim(-1.2, 1.2)
    ax.grid(True, alpha=0.35, linestyle="--")
    ax.legend(loc="upper right", fontsize=7.8)

    plt.tight_layout(rect=[0, 0.01, 1, 0.955])
    p1 = "/home/villa/Cmos/adc_6bits/grafica_barrido_64_codigos.png"
    p2 = "/home/villa/.gemini/antigravity/brain/54310263-9442-4b51-950b-62112373d6fe/grafica_barrido_64_codigos.png"
    plt.savefig(p1, dpi=160)
    shutil.copyfile(p1, p2)
    print("PLOT SAVED:", p1)
