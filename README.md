# Half-Flash ADC

6-bit two-step ("half-flash") ADC designed in the SkyWater SKY130 (`sky130B`) process,
drawn in [xschem](https://xschem.sourceforge.io/) and simulated with ngspice.

## Contents

- [Specification](#specification), [Layout](#layout), [Opening the design](#opening-the-design)
- Design and verification reports (transcribed from four PDF reports, see [Report overview](#report-overview)):
  - [Flash ADC architecture](#flash-adc-architecture)
  - [Comparator design and optimization](#comparator-design-and-optimization), [Comparator characterization](#comparator-characterization), [Comparator with hysteresis](#comparator-with-hysteresis)
  - [Beta multiplier bias](#beta-multiplier-bias), [Poly resistors](#poly-resistors)
  - [Flash ADC transfer function and PVT](#flash-adc-transfer-function-and-pvt), [Flash ADC verification](#flash-adc-verification)
  - [Op-amp buffer design](#op-amp-buffer-design), [Op-amp characterization](#op-amp-characterization), [Integrated op-amp and flash ADC](#integrated-op-amp-and-flash-adc)
  - [Reproducing the tests](#reproducing-the-tests), [Conclusions](#conclusions), [Open items](#open-items), [Differences between the reports](#differences-between-the-reports)
- [Notes](#notes)

## Specification

From [`docs/Seccion3_Especificaciones.docx`](docs/Seccion3_Especificaciones.docx):

| Parameter | Target |
|---|---|
| Resolution | 6 bits: 3 coarse bits (D1) + 3 fine bits (D2) |
| Sampling | 1 MS/s, 1 MHz clock, one-cycle latency |

The block diagram, interfaces and planned tests are in
[`docs/Seccion4_Arquitectura_Pruebas.docx`](docs/Seccion4_Arquitectura_Pruebas.docx).
The documents are written in Spanish.

## Layout

```
xschem/    Schematics (.sch), symbols (.sym), testbenches (tb_*.sch), xschemrc, .spiceinit
scripts/   barrido_64_codigos.py  - sweep over the 64 output codes
figures/   grafica_adc_6bits.png, grafica_barrido_64_codigos.png
results/   Run log, summary CSVs and figures from the 2026-12-14 corner/Monte Carlo run
docs/      Specification and architecture/test-plan sections
```

Top level: `xschem/adc_6bits_top.sch`. Testbenches: `xschem/tb_adc_6bits.sch`, `tb_adc_dac.sch`,
`tb_etapa_b1.sch`, `tb_flash_fino.sch`, `tb_reg_salida_6b.sch`.

The xschem files are kept flat on purpose: xschem resolves symbols by relative path.

## Opening the design

`xschem/xschemrc` expects the SKY130 PDK at `$HOME/pdk/share/pdk` (`PDK=sky130B`).

```
cd xschem
xschem adc_6bits_top.sch
```

## Report overview

The sections below document the building blocks of the design: the rail-to-rail comparator, the beta-multiplier bias, the poly resistors, the 3-bit flash ADC with its encoder, and the Miller op-amp buffer. They transcribe, in English, the contents of four simulation reports (originally in Spanish) written in November 2026. All numbers and tables are kept as reported.

| Label | Report (PDF) | Date | Pages | Subject |
|---|---|---|---|---|
| Report 1 | `informe_pruebas_comparador_sky130.pdf` | PDF created 17 Nov 2026 | 7 | Tests and optimization of the 4-stage rail-to-rail comparator without hysteresis (`tb_comparador.sch`) for the flash ADC in SKY130 |
| Report 2 | `reporte_comparador.pdf` | 23/24 Nov 2026 | 6 | Work report: comparator with hysteresis, beta-multiplier, poly resistors, 3-bit flash ADC, PVT |
| Report 3 | `informe_verificacion_flash_adc_sky130.pdf` | PDF created 24 Nov 2026 | 9 | Verification of the 3-bit flash ADC and comparator: corners, temperature, VDD, mismatch/Monte Carlo, complex waveforms |
| Report 4 | `informe_opamp_y_flash_adc_sky130.pdf` | PDF created 29 Nov 2026 | 10 | Two-stage Miller op-amp buffer and the integrated op-amp + flash ADC, 8 test benches |

How to read these sections:

- **Conditions.** Process SKY130B, VDD = 1.8 V, simulator ngspice (47+, the one launched by xschem), typical corner (tt) and 27 °C unless a table says otherwise.
- **Different design states.** The reports were written at different stages of the comparator design. Report 1 has no hysteresis. Reports 2 and 3 add a latch hysteresis and remove transistor M19. Metrics with the same name therefore differ between sections. See [Differences between the reports](#differences-between-the-reports).
- **Scope.** The reports cover the 3-bit flash blocks (comparator, bias, ladder, encoder, op-amp buffer). They do not cover the 6-bit two-step top level; the results of that design are under `results/`.
- **Relation to this repository.** `comparador.sch`, `comparador.sym`, `beta_multiplier.sch`, `beta_multiplier.sym` and `opamp.sym` in `xschem/` are byte-identical to the standalone `comparador` project the reports characterize. `opamp.sch` in this repository has changed since. The schematics, test benches and scripts the reports refer to (`flash_adc.sch`, `flash_adc_ondas.sch`, `flash_adc_sin_opamp.sch`, `tb_comparador.sch`, `tb_comparador_sym.sch`, `tb_opamp.sch`, `tb_opamp_seguidor.sch`, `codigos_ngspice.txt`) are not in this repository.
- **Plots.** The reports contain many charts. Their key readouts are given as text and tables here; the charts themselves are not reproduced.

## Flash ADC architecture

Source: Report 3 section 1 and Report 2 section 5.

A flash ADC is the fastest converter architecture. It works like a vertical ruler with 7 marks (thresholds T1 to T7). When an unknown voltage `Vtest` arrives, the 7 comparators measure it in parallel and turn on as many `1`s as marks the signal has passed (a thermometer code).

**Block A: resistor reference ladder** (R1 to R8 in `flash_adc.sch`). Eight identical high-resistivity poly resistors (`sky130_fd_pr__res_high_po`, W = 1.41 µm, L = 9.65 µm, about 2.5 kΩ each, about 20 kΩ total) between Vref = 1.375 V and ground. They split 1.375 V into 8 equal steps of 1 LSB = 1.375 V / 8 = 171.875 mV. The 7 intermediate nodes give the fixed references:

| T1 | T2 | T3 | T4 | T5 | T6 | T7 |
|---|---|---|---|---|---|---|
| 171.9 mV | 343.8 mV | 515.6 mV | 687.5 mV | 859.4 mV | 1031.3 mV | 1203.1 mV |

**Block B: self-biased beta-multiplier source** (`beta_multiplier.sch`). Replaces ideal lab sources with a real circuit (Baker Fig. 20.15). It uses two NMOS devices with width ratio K = 24/6 = 4 and a resistor R1 of 11.3 kΩ (`res_xhigh_po`, W = 2.85, L = 15.72) to generate a constant Iref = 5.11 µA (nbias = 0.645 V) that barely changes when VDD fluctuates. It includes 3 start-up transistors (M1, M2, M3) that wake the circuit when the supply turns on and then switch themselves off.

**Block C: bank of 7 rail-to-rail comparators with hysteresis** (`comparador.sch`). Each comparator has 4 stages:

1. Rail-to-rail preamplifier with an NMOS pair (M13-M14) and a PMOS pair (M3-M4), so it can read voltages from 0 V to 1.8 V.
2. Decision circuit: latch M9-M12 connected directly to GND, without diode M19, so it does not push the next stage into triode. The cross-coupled transistors are wider (W = 7.2 µm) than the diode-connected ones (W = 6 µm), which creates a hysteresis window of ±7.3 mV against noise.
3. PMOS differential amplifier (M23-M24 with tail M28 of 25/1).
4. Final CMOS inverter (M25/M27).

**Block D: digital encoder, thermometer to one-hot to binary** (`sky130_fd_sc_hd` cells). It turns the 7 thermometer wires (T1..T7) into a 3-bit binary number (B2, B1, B0, from 000 to 111).

| Stage | Cells | Logic |
|---|---|---|
| Thermometer to one-hot | 6 × `and2b_1` | Hi = Ti · NOT(Ti+1) (A_N = Ti+1), H7 = T7 |
| B0 | `or4_1` | H1 + H3 + H5 + T7 |
| B1 | `or4_1` | H2 + H3 + H6 + T7 |
| B2 | `or4_1` | H4 + H5 + H6 + T7 (equivalent to T4) |

The `and2b_1` gates detect only the highest active step, which removes "bubble errors" when one comparator is wrong. B0 collects the odd codes (1, 3, 5, 7), B1 collects 2, 3, 6, 7 and B2 collects 4, 5, 6, 7. Every cell needs `VPWR=VDD VPB=VDD VGND=GND VNB=GND` and the `.include` of `sky130_fd_sc_hd.spice`. Errors fixed during development: the name of the OR cell for B0 was written as `VGND=GND` (this caused "Too few parameters"), the resistor bodies were floating, and the `.include` was missing.

**Test setup (Report 2).** The ladder is 8 `res_high_po` resistors (W = 1.41, L = 9.65, about 2.5 kΩ) between Vref = 1.375 V and GND. The 7 comparators have `Vinp = Vtest` (ramp 0 to 1.5 V in 20 ms) and `Vinn` at each tap. LSB = 1.375 / 8 = 171.9 mV.

## Comparator design and optimization

Source: Report 1 section 1 (comparator without hysteresis, `tb_comparador.sch`).

**Function in the flash ADC.** It compares the input signal (Vinp) against a fixed reference step (Vinn). If Vinp > Vinn it outputs a logic `1` (1.8 V); if Vinp < Vinn it outputs a logic `0` (0 V). It has 4 cascaded stages: (1) rail-to-rail NMOS + PMOS input, (2) cross-coupled decision circuit (alpha = 1), (3) output differential amplifier (Vo_amp), (4) CMOS inverter (Vout).

**Wiring corrections.** The floating drain of M21 was connected to node Vdecp, and the PMOS tail current-source transistor M28 was added in stage 3 so that M23-M24 no longer load node pbias directly.

**Resizing (W/L).** The original transistors had huge channels (W = 50 µm, L = 4 to 18 µm) that acted as giant capacitors and slowed the decision to about 938 ns. Scaling to compact lengths (L = 0.5 to 1 µm) and making the mirrors 1:1 cut the area 17.3 times and increased the speed 56 to 101 times (delay of only 16.67 ns).

**Table 1. W/L and active area: original vs. optimized design**

| Stage | Transistors | W/L before | W/L now | Area before | Area now | Main effect |
|---|---|---|---|---|---|---|
| 0. Tail mirrors | M18/M17 (N), M1/M6 (P) | 18/3 and 18/6 | 6/1 and 6/1 | 324 µm² | 24 µm² | Symmetric 1:1 mirrors (Itail = 4.83 µA) |
| 1. R2R input | M3, M4 (PMOS pair) | 50/4 | 12.5/1 | 400 µm² | 25 µm² | Keeps W/L = 12.5; Cin down 16 times |
| 1. R2R input | M13, M14 (NMOS pair) | 18/3 | 6/1 | 108 µm² | 12 µm² | Keeps W/L = 6; Cin down 9 times |
| 1. R2R input | M2, M5, M7, M8, M15, M16 | 18/3 | 6/1 | 324 µm² | 36 µm² | 9 times less capacitance on Voutn/Voutp |
| 2. Decision | M20, M21 (P injection) | 50/4 | 12.5/1 | 400 µm² | 25 µm² | Keeps the 2.08× ratio; 16 times less Cgd |
| 2. Decision | M9, M10, M11, M12 | 18/3 | 3/0.5 | 216 µm² | 6 µm² | Keeps alpha = 1.0; regenerates 36 times faster |
| 2. Decision | M19 (DC level) | 18/18 | 12/0.5 | 324 µm² | 6 µm² | Lowers Vdecn/p to 1.35 V; properly activates M28 |
| 3. Output amp | M28 (tail), M23, M24 | 18/3 and 50/4 | 12/1 and 12.5/0.5 | 454 µm² | 24.5 µm² | 10.6 times more active current; high gm |
| 3. Output amp | M26, M22 (N mirror) | 18/6 | 3/1 | 216 µm² | 6 µm² | Centers Vo_amp at 0.65 V (near threshold) |
| 4. Inverter | M25 (P) / M27 (N) | 18/3 and 18/6 | 6/0.5 and 3/0.5 | 162 µm² | 4.5 µm² | Fast symmetric edges (about 4 ns) |
| **Total (28 MOS)** | Complete comparator | L = 3 to 18 µm | L = 0.5 to 1 µm | 2928 µm² | 169.0 µm² | 17.3 times smaller and 56 times faster |

Chart readouts from the report:

- **Area per stage:** before 2928 µm², now 169 µm² (17.3 times smaller).
- **Speed and energy:** delay tp at ±10 mV improved 56 times and at ±2 mV improved 101 times; energy per decision improved 31.5 times (50.59 pJ down to 1.61 pJ).

## Comparator characterization

Source: Report 1 pages 2 to 7 (comparator without hysteresis; Vdd = 1.8 V).

### Test 1: DC operating point (.op) and static power

Both inputs are set to the same voltage (Vinp = Vinn = Vcm = 0.9 V) and the idle currents and voltages are measured, to verify that every transistor is on in its active region.

- **Tail symmetry.** The input tail currents I(Vcola) and I(Vcola1) used to be unequal (3.04 µA vs. 2.29 µA) because the mirrors had L = 6 and L = 3. They now deliver 4.826 µA and 4.825 µA (99.98% symmetry between the NMOS and PMOS branches).
- **Stage 3 (M28) and Vo_amp centering.** Before, diode M19 (18/18) raised Vdecn/p to 1.439 V, leaving only 5 mV across M28. With M19 at 12/0.5, Vdecn/p drops to 1.346 V, M28 recovers 56.5 mV, and Vo_amp sits at 0.647 V (next to the inverter threshold).
- **Total current.** It rises from 29.97 µA (53.94 µW) to 53.52 µA (96.33 µW), which is +23.55 µA per comparator. Because the decision is 56 times faster, the energy spent per decision falls 31.5 times (from 50.59 pJ to 1.61 pJ).

**Table 2. Test 1 results (.op at Vcm = 0.9 V, Vdd = 1.8 V)**

| Parameter / node | Before | Now | Difference | Explanation |
|---|---|---|---|---|
| I(Vcola), NMOS tail | 3.037 µA | 4.826 µA | +1.79 µA | Mirror M18/M17 corrected to 1:1 (6/1 and 6/1) |
| I(Vcola1), PMOS tail | 2.287 µA | 4.825 µA | +2.54 µA | Mirror M1/M6 corrected to 1:1; equals the NMOS tail |
| I(Vcola2), decision stage | 11.590 µA | 20.309 µA | +8.72 µA | More regeneration current in the M9-M12 latch |
| V(Voutn) = V(Voutp) | 1.2090 V | 1.1698 V | −39.2 mV | Symmetric outputs of the rail-to-rail stage 1 |
| V(Vdecn) = V(Vdecp) | 1.4392 V | 1.3464 V | −92.8 mV | Lowered by M19 (12/0.5), 10 times more margin for M28 |
| V(Vo_amp), inverter input | 0.4692 V | 0.6472 V | +178.0 mV | Ends up very close to the inverter trip point (about 0.72 V) |
| Current of 1 comparator | 19.97 µA | 43.52 µA | +23.55 µA | Own consumption, excluding the 10 µA of I0 + I1 |
| Total current I(V1) | 29.97 µA | 53.52 µA | +23.55 µA | Total power: 53.94 µW before vs. 96.33 µW now |
| Flash bank (7 comparators) | 149.8 µA | 314.6 µA | +164.8 µA | The 7 flash comparators use only 0.566 mW in total |

The report also plots branch DC currents (I0 + I1, I(Vcola), I(Vcola1), I(Vcola2), comparator net, total) and nodal voltages at equilibrium (Voutn,p, Vdecn,p, net9, Vo_amp, inverter threshold), before and after.

### Test 2: differential DC sweep (dc V3)

Vinn is fixed at 0.9 V and Vinp is moved very slowly around 0.9 V to see when each stage crosses over and Vout switches from `0` (0.000 V) to `1` (1.800 V).

- **Input offset (Vos).** The exact crossing at Vout = 0.9 V happens at Vos = −68.93 µV (−0.069 mV). A 3-bit flash step is 225 mV (112.5 mV for 4 bits), so this error is 0.03% of one step.
- **DC gain and transition zone.** The DC gain is 101.9 dB = 123,900 V/V. Only Vin,min = 14.53 µV is needed to swing the output from 0 V to the full 1.8 V, which rules out any dead zone in the decision circuit.

Static parameters obtained in Test 2 (Vcm = 0.9 V):

| Quantity | Value |
|---|---|
| Stage 1 gain (Voutp − Voutn) | 1.70 V/V (4.63 dB) |
| Cumulative gain, stages 1 + 2 (Vdecn − Vdecp) | 43.1 V/V (32.7 dB) |
| Cumulative gain, stages 1 + 2 + 3 (Vo_amp) | 958.6 V/V (59.6 dB) |
| Total gain, stages 1 to 4 (Vout) | 123,900 V/V (101.9 dB) |
| Logic levels | VOL = 0.000 V, VOH = 1.800 V |
| Minimum resolution Vin,min | 14.53 µV |
| Offset at crossing | Vos = −68.93 µV |
| Peak differential gain dV(Vout)/dVid | 123.9 kV/V |

### Test 3: input common-mode sweep, ICMR (dc V2)

Verifies rail-to-rail operation (0 V to 1.8 V) of the NMOS and PMOS pairs at the 7 flash ADC levels. The common-mode voltage Vcm (V2) is moved from 0 V to the supply (1.8 V) while the tail currents of the two stage-1 current sources are plotted: I(Vcola) for the NMOS pair (M13-M14) and I(Vcola1) for the PMOS pair (M3-M4).

- **Low zone (0 to 0.45 V, step 1):** the NMOS pair is off and the PMOS pair works at 100%.
- **Middle zone (0.45 to 1.35 V, steps 2 to 6):** both pairs work together.
- **High zone (1.35 to 1.8 V, step 7):** the PMOS pair turns off and the NMOS pair keeps control at 100%.

The 7 steps sit at Vref,k = k · 0.225 V: 0.225, 0.450, 0.675, 0.900, 1.125, 1.350 and 1.575 V.

**Table 3. Static behavior at the 7 steps of a 3-bit flash ADC**

| Flash step | Vcm | Active input pair | I(Vcola) NMOS | I(Vcola1) PMOS | Offset Vos | Total DC gain |
|---|---|---|---|---|---|---|
| Comparator 1 | 0.225 V | PMOS pair only (M3-M4) | 0.00 µA | 4.95 µA | −63.21 µV | 99.64 dB (95.9 kV/V) |
| Comparator 2 | 0.450 V | Handoff PMOS to both | 2.62 µA | 4.89 µA | −61.43 µV | 100.86 dB (110.4 kV/V) |
| Comparator 3 | 0.675 V | Both pairs (NMOS + PMOS) | 4.78 µA | 4.85 µA | −68.42 µV | 101.88 dB (124.1 kV/V) |
| Comparator 4 | 0.900 V | Both pairs (exact center) | 4.83 µA | 4.83 µA | −68.93 µV | 101.89 dB (124.3 kV/V) |
| Comparator 5 | 1.125 V | Both pairs (NMOS + PMOS) | 4.86 µA | 4.76 µA | −67.27 µV | 101.94 dB (125.0 kV/V) |
| Comparator 6 | 1.350 V | Handoff both to NMOS | 4.89 µA | 1.61 µA | −49.67 µV | 102.43 dB (132.3 kV/V) |
| Comparator 7 | 1.575 V | NMOS pair only (M13-M14) | 4.92 µA | 0.00 µA | −42.84 µV | 102.52 dB (133.7 kV/V) |

### Test 4: step transient response (tran)

A square pulse is applied to the differential input (from −10 mV to +10 mV at t = 5 µs, and from +10 mV to −10 mV at t = 15 µs) and the time Vout takes to cross 50% of Vdd (0.9 V) is measured.

- **Why it got up to 101 times faster.** CMOS response time is τ = R · C. Reducing the transistors 17.3 times (less capacitance) and opening stage 3 current 10.6 times lets every node charge almost instantly.
- **Rise/fall symmetry.** Before, tpLH (1113 ns) and tpHL (763 ns) differed by 350 ns. Now tpLH = 16.95 ns and tpHL = 16.39 ns (only 0.56 ns apart at ±10 mV, and less than 0.02 ns apart at ±2 mV).

**Table 4. Simulated delays vs. overdrive**

| Overdrive | tp before | tpLH now | tpHL now | tp now | Improvement |
|---|---|---|---|---|---|
| ±2 mV | 2328.7 ns | 23.05 ns | 23.07 ns | 23.06 ns | 101.0× |
| ±5 mV | 1439.2 ns | 18.11 ns | 18.06 ns | 18.08 ns | 79.6× |
| ±10 mV | 937.9 ns | 16.95 ns | 16.39 ns | 16.67 ns | 56.3× |
| ±50 mV | 438.1 ns | 10.35 ns | 8.60 ns | 9.47 ns | 46.3× |

Plot readouts: the delay-vs-overdrive curve goes from 2329 ns to 438 ns before and from 23.1 ns to 9.5 ns now. The zoomed transition shows switching in 16.95 ns (tpLH).

**What it means for the sampling rate.** With a delay of 16.67 ns (and 23.06 ns in the hard ±2 mV case), the comparator takes complete decisions in under 25 ns. This lets the flash ADC run comfortably at clock rates from 1 MS/s to 25 MS/s without falling into a dynamic dead zone (metastability).

### Tests 5a and 5b: frequency response (.ac, Bode)

A small sinusoid (AC 1 on V3) is swept from 1 Hz to 10 GHz. Test 5a (V3 = 0 V) measures stages 1, 2 and 3 at equilibrium. In 5b, V3 is set to the exact crossing point (Vos = −68.93 µV, where Vout = 0.9 V) so that the digital inverter of stage 4 shows its real gain of 101.9 dB. The two key points of each curve are the cut-off frequency f−3dB and the unity-gain frequency UGBW (0 dB crossing). The stage 3 bandwidth rose 960 times (from 5.57 kHz to 5.35 MHz).

Readouts of the cumulative magnitude Bode plot:

- Stage 1 (Voutp − Voutn): 4.63 dB, f−3dB = 81.6 MHz.
- Stages 1 + 2 (Vdecn − Vdecp): 32.4 dB, f−3dB = 14.4 MHz.
- Stages 1 + 2 + 3 (Vo_amp): 59.4 dB, f−3dB = 5.35 MHz.
- Total, stages 1 to 4 (Vout): 101.9 dB, f−3dB = 1.44 MHz, UGBW = 417.5 MHz.
- Total phase: −51.6° at f−3dB = 1.44 MHz and −402° at UGBW = 417.5 MHz.

**Table 5. Frequency response (.ac): base design vs. optimized design**

| Stage measured | Gain before | f−3dB before | UGBW before | Gain now | f−3dB now | UGBW now | f−3dB improvement |
|---|---|---|---|---|---|---|---|
| Stage 1 (Voutp − Voutn) | 4.56 dB | 4.65 MHz | 6.16 MHz | 4.63 dB | 81.56 MHz | 109.89 MHz | 17.5× wider |
| Stages 1 + 2 (Vdecn − Vdecp) | 38.72 dB | 205.1 kHz | 8.33 MHz | 32.43 dB | 14.37 MHz | 216.47 MHz | 70.1× wider |
| Stages 1 + 2 + 3 (Vo_amp) | 78.18 dB | 5.57 kHz | 2.11 MHz | 59.37 dB | 5.35 MHz | 177.05 MHz | 960.0× wider |
| Total, stages 1 to 4 (Vout) | 118.13 dB | 1.95 kHz | 6.90 MHz | 101.89 dB | 1.44 MHz | 417.51 MHz | 738.4× wider |

### Tests 5c and 5d: CMRR(f) and Bode at the 7 flash steps

- **Test 5c, common-mode rejection CMRR(f).** AC 1 is injected on V2 (moving Vinp and Vinn together) to measure how much common-mode noise leaks to the output (Acm), and subtract it from the differential gain: CMRR_dB = Ad_dB − Acm_dB. At the center (0.9 V), while the useful signal is amplified by +101.89 dB, common-mode noise is attenuated by −23.79 dB, giving CMRR = 125.68 dB (about 1.9 million times more sensitive to the differential signal than to common-mode noise).
- **Test 5d, frequency response at the 7 flash steps (0.225 V to 1.575 V).** The Bode diagram is evaluated at the 7 reference levels of a 3-bit flash. The 7 curves overlap almost identically (gain between 99.6 dB and 102.5 dB, f−3dB between 1.44 MHz and 1.85 MHz, UGBW between 361 MHz and 440 MHz), so no comparator on the ladder lags behind.

**Table 6. Frequency (f−3dB, UGBW) and common-mode rejection (CMRR) at the 7 steps**

| Flash step | Vcm (Vref,k) | Active pair | Differential gain | f−3dB | UGBW (0 dB) | Common-mode Acm | CMRR |
|---|---|---|---|---|---|---|---|
| Step 1 | 0.225 V | PMOS only (M3-M4) | 99.64 dB | 1.82 MHz | 360.9 MHz | −12.28 dB | 111.92 dB |
| Step 2 | 0.450 V | Handoff PMOS to both | 100.86 dB | 1.72 MHz | 383.6 MHz | −0.12 dB | 100.98 dB |
| Step 3 | 0.675 V | Both (NMOS + PMOS) | 101.88 dB | 1.45 MHz | 413.6 MHz | −2.90 dB | 104.77 dB |
| Step 4 | 0.900 V | Both (exact center) | 101.89 dB | 1.44 MHz | 417.5 MHz | −23.79 dB | 125.68 dB |
| Step 5 | 1.125 V | Both (NMOS + PMOS) | 101.94 dB | 1.46 MHz | 414.3 MHz | +12.64 dB | 89.30 dB |
| Step 6 | 1.350 V | Handoff both to NMOS | 102.43 dB | 1.75 MHz | 423.4 MHz | +20.11 dB | 82.32 dB |
| Step 7 | 1.575 V | NMOS only (M13-M14) | 102.52 dB | 1.85 MHz | 439.6 MHz | −21.11 dB | 123.63 dB |

## Comparator with hysteresis

Source: Report 2 section 1, plus Report 3 for the hysteresis behavior.

**Topology** (like Baker Fig. 27.9): complementary preamplifier (NMOS pair M13/M14 and PMOS pair M3/M4), decision circuit (NMOS latch M9-M12), second stage with PMOS input (M23/M24, tail M28) and output inverter (M25/M27).

### Problems solved

- **M28 and M25 in triode.** The diode M19 under the latch raised the common mode of Vdec to about 1.59 V, outside the input common-mode range (ICMR) of the PMOS second stage (about 0.3 to 1.07 V). M19 was removed.
- **Unbalanced inputs.** Vinn was at 0.9 V above Vcm (1.8 V absolute). Vinp and Vinn are now both referenced to Vcm = 0.9 V.
- **Quotation marks in the code block.** xschem cuts the block at the first double quotation mark, so all the code is written without quotation marks.

### Hysteresis and DC "stripes"

With the latch at 7.2/6 (cross-coupled / diode-connected), the thresholds are about ±7.3 mV. A DC sweep has no memory. Inside the hysteresis window several solutions exist (two stable, one unstable) and the solver jumps between them, which is why 1-0-1 stripes appear. The transient with a ramp follows the real stable branch. With the four latch transistors equal (W = 6) the hysteresis disappears and the DC and derivative results are valid.

### Gain (without hysteresis, W = 6)

| Measure | Value |
|---|---|
| Maximum differential gain | about 1.1×10⁵ V/V (101 dB) |
| Input offset Vos | about −30 µV |
| Width of the linear zone | about 16 µV |
| Preamplifier gain | about 1.7 V/V |

### Frequency response

For the AC analysis, Vinp is biased at the offset (`alter Vinp = vos`); otherwise the output is saturated and the AC result is meaningless.

| Measure | Value |
|---|---|
| A0 | 101 dB |
| f−3dB (bandwidth) | 2.78 MHz |
| fu (0 dB) | 426 MHz |
| Phase = −180° | at 22.6 MHz, with 73.6 dB of gain still left |
| Phase margin | about −225° (oscillates as a follower) |

**Conclusion.** The comparator is not suitable as the amplifier of a sample-and-hold. It has about 4 uncompensated stages. The S/H needs a compensated OTA (two-stage Miller or folded cascode, PM ≥ 60°); the comparator goes after the S/H.

### Currents with pbias from the beta-multiplier

| | M6 = 6/1 | M6 = 12/1 |
|---|---|---|
| Id M6 (PMOS tail) | 2.7 µA | 4.9 µA |
| Id M28 | 5.25 µA | 5.25 µA |
| Total consumption | 48.5 µA | 58.5 µA |
| Hysteresis | +6.9 / −7.4 mV | +7.2 / −7.5 mV |

### Operating point

`show m : id gm vds vdsat` lists all MOSFETs, including internal ones. The loop in section 5 of `codigos_ngspice.txt` classifies each device as SAT / TRIODE / CUTOFF. Result: everything is in saturation except MSU1 (triode, as expected) and MSU3 (cutoff, as expected). With Vinp = Vinn exactly and a latch with hysteresis, the `.op` can land on the metastable point (Vdecp = Vdecn, Vout about 1.41 V); use `alter Vinp = 10m` to see the real state (M25 in triode with Vout = 1.8 V).

### Summary of Report 2

| Block | Main result |
|---|---|
| Comparator (Baker Fig. 27.9) | Hysteresis ±7.3 mV (latch 7.2/6). Without hysteresis: Av about 1.1×10⁵ (101 dB), Vos about −30 µV |
| Frequency response | A0 = 101 dB, f−3dB = 2.78 MHz, fu = 426 MHz. Unstable in closed loop (PM about −225°) |
| Beta-multiplier | KPn = 131 µA/V², K = 4 gives R = 11.3 kΩ; Iref = 5.11 µA with start-up (no `.nodeset`) |
| Poly resistors | `xhigh_po`: effective Rs about 2179 Ω/□ (W = 0.69). For 2.5 kΩ, `res_high_po` W = 1.41 L = 9.65 is preferable |
| 3-bit flash ADC | Thermometer to one-hot to binary encoder with `sky130_fd_sc_hd` cells. LSB = 171.9 mV |
| PVT (63 cases) | All codes correct. Threshold error up to +11.9 mV (< 7% of an LSB); LSB 171.2 to 171.9 mV |

## Beta multiplier bias

Source: Report 2 sections 2 and 3, Report 3 section 1 and Report 4 section 2 (Baker Fig. 20.15).

### KPn extraction

An `nfet_01v8` 6/1 NMOS in diode connection at 5 µA; KPn = gm² / (2 · Id · W/L).

| V(d) | Vth | gm | KPn |
|---|---|---|---|
| 0.644 V | 0.588 V | 88.7 µS | 131 µA/V² |

Note: Vov is about 56 mV (almost weak inversion), so the square law is only approximate.

### Equation 20.23 with K = 4

IREF = 2 / (R² · KPn · (W/L)1) · (1 − 1/√K)²

Solving for R: R = √(2 / (IREF · KPn · (W/L)1)) · (1 − 1/√K) = 22.56 kΩ · 0.5 = 11.3 kΩ. This was checked against the example in the book: 6.45 kΩ, which matches the book's 6.5 kΩ.

### Dimensions and start-up

| Device | W/L | Connection (D G S) |
|---|---|---|
| M1 (xm19) | 6/1 | nbias nbias GND |
| M2 (xm29) | 24/1 | pbias nbias R |
| M3, M4 (xm30, xm31) | 12/1 | PMOS mirror |
| MSU1 | 6/1 | x nbias GND |
| MSU2 | 1/20 | weak pull-up |
| MSU3 | 1/1 | pbias x nbias |
| R | `xhigh_po` W = 0.69 L = 3.6 | about 11.3 kΩ |

| Case | V(nbias) | Iref |
|---|---|---|
| With start-up (VDD ramp 0 to 1.8 V) | 0.645 V | 5.11 µA |
| Without MSU3 | 0.154 V | stuck at zero current |
| Node X after starting | 12.6 mV | MSU3 off |

The start-up draws about 1.1 µA permanently through MSU2. The `.nodeset` only works in simulation; in silicon the start-up replaces it.

### Other descriptions of the same block

- **Report 3:** two NMOS with width ratio K = 24/6 = 4, R1 = 11.3 kΩ (`res_xhigh_po`, W = 2.85, L = 15.72), Iref = 5.11 µA with nbias = 0.645 V, and 3 start-up transistors (M1, M2, M3).
- **Report 4:** Iref = 5.11 µA independent of VDD, nbias = 0.646 V, pbias = 0.701 V; the block draws 11.36 µA in total and acts as a self-biased PTAT reference.
- **Report 3, why it is insensitive to VDD:** the beta-multiplier fixes its current through the closed loop between M19, M29 and R1, depending only on VGS19 − VGS29 = Iref · R1 (independent of VDD to first order).
- **Report 3, resistor corners:** at corner hh (high R) the tail current falls to 4.24 µA; at corner ll (low R) it rises to 6.01 µA.

### Symbols and hierarchy in xschem

- A single `iopin` per net (VDD, GND); everything else uses a `lab_pin` of the same name, to avoid duplicated pins.
- 3-terminal transistors (`nfet3`/`pfet3`) with the property `body=VDD/GND`: the text is resolved against the subcircuit pin.
- Internal nodes carry the instance prefix: `x2.vdecp`, `x2.x1.nbias` (the beta-multiplier inside the comparator).
- To select all `gnd` symbols: Ctrl+F, token `cell::name`, value `gnd.sym`, mode Select.

## Poly resistors

Source: Report 2 section 4.

### Characterization of `res_xhigh_po` (W = 0.69, L = 5)

| Measure | Result |
|---|---|
| R | 15.73 kΩ |
| Effective Rs | about 2179 Ω/□ (not 2000) |
| Contact resistance | about 0 |
| Voltage 0.1 to 1.8 V | −0.8 % |
| Corners ll / hh | −15 % / +15 % |
| Temperature | Model tc1 about −2470 ppm/°C, but ngspice does NOT apply it (behavioral resistance) |

The effective Rs depends on the width (W − 0.056 µm, plus a penalty if W < 0.69): 2573 Ω/□ at W = 0.35, 2087 at W = 1.41 and 2036 at W = 5.73. The resistor corners are hh / ll / hl / lh, not ss / ff.

### Most stable geometry for 11.3 kΩ (`xhigh_po`)

| W | L | Voltage coefficient | σ mismatch | Area |
|---|---|---|---|---|
| 0.69 | 3.59 | −1.39 % | 2.95 % | 2.5 µm² |
| 1.41 | 7.62 | −0.53 % | 1.42 % | 10.7 µm² |
| 2.85 | 15.72 | −0.15 % | 0.69 % | 45 µm² |
| 5.73 | 31.97 | −0.04 % | 0.34 % | 183 µm² |

### 2.5 kΩ resistor

| Type | W | L | Voltage coefficient | σ mismatch |
|---|---|---|---|---|
| `xhigh_po` | 0.69 | 0.80 | −11.2 % | 6.25 % |
| `xhigh_po` | 2.85 | 3.43 | −2.1 % | 1.48 % |
| `high_po` | 0.69 | 4.19 | 0 % | 1.21 % |
| `high_po` | 1.41 | 9.65 | 0 % | 0.56 % |
| `high_po` | 2.85 | 20.69 | 0 % | 0.27 % |

`res_high_po` (about 325 Ω/□) has a TC of about +500 ppm/°C, which is simulated (2.435 kΩ at −40 °C, 2.640 kΩ at 125 °C). Its positive TC partly compensates the mobility drop in the beta-multiplier (Iref ∝ 1/(R² · KPn)).

## Flash ADC transfer function and PVT

Source: Report 2 sections 5 and 6.

### Simulated transfer function (corner ff, 27 °C)

LSB = 1.375 / 8 = 171.9 mV. The report plots the output code (0 to 7) against Vtest (0 to 1.5 V).

Thresholds on the rising ramp (ff):

| Threshold | T1 | T2 | T3 | T4 | T5 | T6 | T7 |
|---|---|---|---|---|---|---|---|
| Ideal [V] | 0.172 | 0.344 | 0.516 | 0.688 | 0.859 | 1.031 | 1.203 |
| Measured [V] | 0.180 | 0.352 | 0.523 | 0.695 | 0.867 | 1.039 | 1.210 |

The shift of about +7 to +8 mV is the latch hysteresis (only the rising threshold is measured).

### PVT variation

7 corners × temperature (−40, 27, 125 °C) × VDD (1.62, 1.8, 1.98 V) = 63 transient simulations. Ideal Vref = 1.375 V. Errors are relative to the ideal threshold.

| Corner | LSB [mV] | Error T1 [mV] | Error T7 [mV] |
|---|---|---|---|
| tt | 171.5 – 171.8 | +7.4 … +8.8 | +5.6 … +7.9 |
| ss | 171.5 – 171.8 | +7.6 … +8.8 | +5.4 … +8.1 |
| ff | 171.6 – 171.8 | +7.3 … +8.8 | +5.8 … +7.9 |
| sf | 171.5 – 171.8 | +7.2 … +8.0 | +5.2 … +7.6 |
| fs | 171.2 – 171.8 | +8.0 … +11.9 | +6.3 … +8.5 |
| hh (high R) | 171.5 – 171.9 | +7.2 … +8.3 | +5.3 … +7.6 |
| ll (low R) | 171.5 – 171.8 | +8.0 … +9.5 | +5.7 … +8.3 |

- All codes are correct in the 63 cases. Worst case: fs, 125 °C, 1.62 V, with +11.9 mV (7% of an LSB).
- The resistor corners do not move the thresholds: the ladder depends on the ratio between resistors. They do change the ladder current and the Iref of the beta-multiplier.
- Temperature is changed with `set temp = $t` (`option temp` does not work inside `.control`).

Code used:

```
.control
  save all
  foreach t -40 27 125
    foreach vdd 1.62 1.8 1.98
      set temp = $t
      alter V1 = $vdd
      tran 10u 20m
      meas tran vt1 find v(vtest) when v(t1)=0.9 rise=1
      meas tran vt4 find v(vtest) when v(t4)=0.9 rise=1
      meas tran vt7 find v(vtest) when v(t7)=0.9 rise=1
      let lsb = (vt7 - vt1)/6*1000
      let err1 = (vt1 - 0.171875)*1000
      let err7 = (vt7 - 1.203125)*1000
      echo RES $t $vdd $&vt1 $&vt4 $&vt7 $&lsb $&err1 $&err7
    end
  end
.endc
```

## Flash ADC verification

Source: Report 3 (3-bit flash ADC and comparator with hysteresis, files in the `comparador` project).

### Metrics

- **LSB.** The height in millivolts of each step of the ADC ladder. Ideally Vref / 2³ = 1.375 V / 8 = 171.875 mV. In practice it is computed from the distance between the first threshold (VT1) and the seventh (VT7) divided by the 6 steps in between: LSB_real = (VT7 − VT1) / 6.
- **DNL (differential non-linearity).** Compares the real width of each step with the ideal width of 1 LSB: DNL_k = [(VT,k+1 − VT,k) − LSB] / LSB. If DNL_k = +0.10 LSB, that step is 10% wider than normal. If a step reaches DNL = −1.0 LSB (or |DNL| ≥ 0.5 LSB as the safe-design criterion), one threshold lands on top of the next and a missing code appears.
- **INL (integral non-linearity).** The accumulated error along the ladder relative to a perfect straight line joining the first and last step: INL_k = [VT,k − (VT,1 + (k−1) · LSB)] / LSB.
- **Hysteresis window** (Vhyst = VT,rising − VT,falling). The difference between the voltage at which the comparator switches from `0` to `1` on a rising signal (+7.4 mV above ideal) and the voltage at which it returns from `1` to `0` on a falling signal (−7.4 mV below ideal). This total of about 14.8 mV acts as a shock absorber against electrical noise: noise smaller than 7.4 mV cannot make the digital output flicker.
- **f−3dB and UGBW.** In the Bode diagram (.ac), f−3dB is the frequency up to which the comparator keeps its maximum gain of about 101 dB (where it falls just 3 dB). UGBW is the frequency where the gain falls to 0 dB (1× multiplication); it marks the physical speed limit of the transistors (about 438 MHz).

### Executive summary of all tests

| Test block | File | Conditions | Result in simulation | Status |
|---|---|---|---|---|
| 1. DNL, INL and hysteresis | `flash_adc.sch` | 9 corners: tt, ss, sf, fs, ff, hh, ll, ss_hh, ff_ll | LSB = 171.46 to 171.92 mV; DNL ≤ 0.0179 LSB; INL ≤ 0.0179 LSB (< 0.5 LSB) | PASS |
| 2. Bandwidth and tp | `tb_comparador_sym` | 9 MOSFET corners + resistor corners (hh/ll) | A0 = 99.2 to 102.6 dB; f−3dB = 2.38 to 3.63 MHz; UGBW = 386 to 501 MHz | PASS (high speed) |
| 3. Temperature | flash + comparator | 5 temperatures: −40, 0, 27, 85, 125 °C | LSB varies 0.14 mV; f−3dB = 2.29 to 4.53 MHz; DNL ≤ 0.0176 LSB | PASS (stable) |
| 4. VDD fluctuations | flash + comparator | VDD from 1.62 V to 1.98 V (±10% of 1.8 V) | Icola varies ±3.9%; tp = 60.99 to 59.34 ns; DNL ≤ 0.0181 LSB | PASS (immune) |
| 5. Mismatch and Monte Carlo | flash + comparator | 28 chips: tt_mm, mc, ss_mm, ff_mm, sf_mm, fs_mm | Mean DNL = 0.0935 LSB; worst DNL = 0.1866 LSB; worst INL = 0.1418 LSB | 100%, 0 missing codes |
| 6. Four unusual waveforms | `flash_adc_ondas` | Multi-harmonic, chirp, threshold noise, ECG | Exact reconstruction 0..7; hysteresis filters ±4.5 mV noise | PASS (0 glitches) |

### Transfer curve, hysteresis and steps T1 to T7

Corner tt, 27 °C, VDD = 1.8 V.

- **Hysteresis shift, rising vs. falling.** When Vtest rises from 0 V to 1.5 V, each comparator waits for Vtest to exceed the ladder voltage by about +7.16 mV on average before switching to `1`. When Vtest falls from 1.5 V toward 0 V, each comparator keeps the `1` until Vtest falls about −7.68 mV below the ideal tap. The report text quotes T1 (ideal tap 171.88 mV) switching at 179.52 mV and turning off at 164.30 mV; the table below gives 179.18 mV and 163.95 mV.
- **Center point.** Averaging the rising and falling thresholds, VT,center = (VT,rising + VT,falling) / 2, cancels the hysteresis and gives the real electrical center of each step. The report text quotes 171.91, 343.62, 515.05, 686.99, 858.95, 1030.78 and 1201.96 mV and says these agree with the ideal ladder values to better than 1 mV. The table below lists slightly different centers.
- **Why the DC sweep shows stripes but the ramp transient is clean.** With hysteresis (positive feedback, alpha = 1.2 > 1), two stable solutions (`0` and `1`) exist inside the ±7.4 mV window. A static `.dc` analysis has no memory and jumps between them; a `.tran` analysis with a ramp keeps the charge on the nodes and follows the real hysteresis loop.

**Detailed table of the 7 thresholds (corner tt, 27 °C, VDD = 1.8 V)**

| Threshold | Binary transition | Ideal | Rising | Falling | Electrical center | Hysteresis width | Step width | DNL step | INL threshold |
|---|---|---|---|---|---|---|---|---|---|
| T1 | 000 → 001 | 171.88 mV | 179.18 mV | 163.95 mV | 171.56 mV | 15.22 mV | 170.98 mV | −0.0048 LSB | +0.0000 LSB |
| T2 | 001 → 010 | 343.75 mV | 350.16 mV | 334.93 mV | 342.55 mV | 15.22 mV | 173.11 mV | +0.0075 LSB | −0.0048 LSB |
| T3 | 010 → 011 | 515.62 mV | 523.27 mV | 508.25 mV | 515.76 mV | 15.01 mV | 171.90 mV | +0.0005 LSB | +0.0027 LSB |
| T4 | 011 → 100 | 687.50 mV | 695.17 mV | 679.58 mV | 687.37 mV | 15.59 mV | 170.98 mV | −0.0049 LSB | +0.0032 LSB |
| T5 | 100 → 101 | 859.38 mV | 866.14 mV | 850.55 mV | 858.35 mV | 15.59 mV | 172.53 mV | +0.0042 LSB | −0.0017 LSB |
| T6 | 101 → 110 | 1031.25 mV | 1038.67 mV | 1025.27 mV | 1031.97 mV | 13.40 mV | 171.39 mV | −0.0025 LSB | +0.0025 LSB |
| T7 | 110 → 111 | 1203.12 mV | 1210.06 mV | 1196.25 mV | 1203.15 mV | 13.81 mV | n/a | n/a | +0.0000 LSB |

Plot readouts: staircase transfer curve with the hysteresis loop (ideal ladder, rising ramp, falling ramp) and the hysteresis window per comparator, with average rising deviation +7.2 mV, average center about −0.3 mV and average falling deviation −7.7 mV.

### Test 1: DNL, INL and hysteresis across corners

Nine corners: tt, ss, sf, fs, ff, hh (+15% R), ll (−15% R), ss_hh and ff_ll.

**Why the flash ADC is so immune to global corners**

1. **Invariance of the resistive divider in hh and ll.** In corners hh and ll the poly sheet resistance varies ±15% across the wafer. Each ladder resistor goes from 2.50 kΩ (tt) to 2.88 kΩ (hh) or 2.13 kΩ (ll). But the voltage at node k is Vref,k = Vref · (k · R) / (8 · R) = (k/8) · Vref, so the ±15% factor multiplies both numerator and denominator and cancels. That is why the measured LSB is 171.83 mV in hh and 171.89 mV in ll (a difference of only 0.06 mV).
2. **Where hh and ll do act.** They act on resistor R1 (11.3 kΩ) of the beta-multiplier that biases each comparator. In hh (high R) the tail current falls to 4.24 µA, which reduces the overdrive Vov of the latch transistors M9-M12 and narrows the hysteresis window to 14.34 mV (±7.17 mV). In ll (low R) the tail current rises to 6.01 µA, which increases Vov and widens the hysteresis window to 16.10 mV (±8.05 mV).
3. **Asymmetric MOSFET corners (sf and fs).** In a rail-to-rail comparator, step T1 (0.172 V) is read only by the PMOS pair (M3-M4), the central steps T3 to T5 by both pairs, and T7 (1.203 V) mainly by the NMOS pair (M13-M14). In corner fs (fast NMOS with low Vth, slow PMOS with high Vth), the transition between the PMOS and NMOS regions produces the largest relative variation between T1 and T7, giving the maximum DNL of the 9 corners: 0.0179 LSB (3.08 mV), still 28 times below the 0.5 LSB limit.

**Table 1. Linearity (LSB, DNL, INL) and hysteresis in the 9 process and resistor corners**

| Corner | Physical description | LSB rising | Shift | Hysteresis window | DNL max (rising) | INL max (rising) | DNL center | INL center |
|---|---|---|---|---|---|---|---|---|
| tt | Typical MOSFET / typical R | 171.81 mV | +7.16 mV | 14.84 mV | 0.0075 LSB | 0.0048 LSB | 0.0098 LSB | 0.0055 LSB |
| ss | Slow MOSFETs (slow-slow) | 171.46 mV | +7.68 mV | 15.58 mV | 0.0115 LSB | 0.0115 LSB | 0.0058 LSB | 0.0051 LSB |
| sf | Slow NMOS / fast PMOS | 171.84 mV | +7.63 mV | 15.05 mV | 0.0095 LSB | 0.0099 LSB | 0.0061 LSB | 0.0061 LSB |
| fs | Fast NMOS / slow PMOS | 171.66 mV | +7.89 mV | 15.81 mV | 0.0179 LSB | 0.0179 LSB | 0.0125 LSB | 0.0109 LSB |
| ff | Fast MOSFETs (fast-fast) | 171.89 mV | +7.59 mV | 15.02 mV | 0.0166 LSB | 0.0166 LSB | 0.0055 LSB | 0.0055 LSB |
| hh | High resistors (+15%) | 171.83 mV | +7.07 mV | 14.34 mV | 0.0169 LSB | 0.0108 LSB | 0.0126 LSB | 0.0078 LSB |
| ll | Low resistors (−15%) | 171.89 mV | +8.35 mV | 16.10 mV | 0.0165 LSB | 0.0165 LSB | 0.0104 LSB | 0.0123 LSB |
| ss_hh | Slow MOS + high R (min I) | 171.70 mV | +7.46 mV | 15.28 mV | 0.0101 LSB | 0.0129 LSB | 0.0083 LSB | 0.0080 LSB |
| ff_ll | Fast MOS + low R (max I) | 171.92 mV | +8.13 mV | 16.35 mV | 0.0164 LSB | 0.0164 LSB | 0.0067 LSB | 0.0092 LSB |

### Test 2: bandwidth (f−3dB, UGBW) and delay (tp) across corners

AC (.ac) and time (.tran) analysis of `comparador.sch` in MOSFET and resistor corners.

1. **Why bandwidth depends on Iref.** In each comparator stage the cut-off frequency is f−3dB = 1 / (2π · R_out · C_node). Both the transconductance gm and the output conductance gds = 1/R_out of a MOSFET are proportional to the bias current ID. In the beta-multiplier the current is Iref = 2 / [R1² · KPn · (W/L)] · (1 − 1/√K)².
2. **Corner hh (+15% R) vs. corner ll (−15% R).** In hh, raising R1 by 15% lowers I(Vcola) by 14.7% (from 4.97 µA to 4.24 µA), so f−3dB falls from 2.90 MHz to 2.63 MHz and the unity-gain frequency UGBW falls from 438.4 MHz to 399.8 MHz. In ll, lowering R1 by 15% raises I(Vcola) by 20.9% (to 6.01 µA), lifting f−3dB to 3.26 MHz and UGBW to 487.1 MHz.
3. **Interpreting the propagation delay tp (about 55 to 68 ns).** Unlike the test bench without hysteresis, where a ±10 mV step switched in 16.7 ns, here the comparator has a ±7.4 mV hysteresis window. When the input pulse jumps from −10 mV to +10 mV, the first 17.4 mV of the jump are used to overcome the hysteresis threshold (+7.4 mV), leaving only +2.6 mV of net effective overdrive. Resolving +2.6 mV effective in 55 to 66 ns across all corners confirms excellent dynamic regeneration.

**Table 2. Frequency response (.ac) and transient (.tran) of the comparator in the 9 corners**

| Corner | Gain A0 | f−3dB | UGBW (0 dB) | I(Vcola) N | I(Vcola1) P | Idd | tpLH (rising) | tpHL (falling) | tp |
|---|---|---|---|---|---|---|---|---|---|
| tt | 101.08 dB | 2.90 MHz | 438.4 MHz | 4.97 µA | 4.97 µA | 67.0 µA | 65.37 ns | 54.58 ns | 59.97 ns |
| ss | 102.60 dB | 2.63 MHz | 422.4 MHz | 5.02 µA | 5.01 µA | 66.5 µA | 68.42 ns | 56.61 ns | 62.51 ns |
| sf | 101.55 dB | 2.74 MHz | 440.2 MHz | 4.91 µA | 4.81 µA | 64.9 µA | 59.03 ns | 49.92 ns | 54.47 ns |
| fs | 99.62 dB | 3.23 MHz | 431.0 MHz | 5.04 µA | 5.12 µA | 69.0 µA | 73.92 ns | 62.95 ns | 68.44 ns |
| ff | 99.17 dB | 3.25 MHz | 449.7 MHz | 4.93 µA | 4.93 µA | 67.3 µA | 62.43 ns | 53.00 ns | 57.71 ns |
| hh | 100.63 dB | 2.63 MHz | 399.8 MHz | 4.24 µA | 4.24 µA | 57.4 µA | 68.59 ns | 57.95 ns | 63.27 ns |
| ll | 101.58 dB | 3.26 MHz | 487.1 MHz | 6.01 µA | 6.01 µA | 80.4 µA | 62.57 ns | 51.63 ns | 57.10 ns |
| ss_hh | 102.18 dB | 2.38 MHz | 386.1 MHz | 4.28 µA | 4.27 µA | 57.0 µA | 71.90 ns | 60.13 ns | 66.02 ns |
| ff_ll | 99.73 dB | 3.63 MHz | 500.8 MHz | 5.95 µA | 5.96 µA | 80.8 µA | 59.89 ns | 50.22 ns | 55.05 ns |

### Test 3: temperature and VDD variations

Thermal analysis (−40 °C to +125 °C) and regulation against the VDD supply (1.62 V to 1.98 V).

1. **Temperature (−40 °C to +125 °C).** A MOS transistor at low current (about 5 µA, near moderate/weak inversion) shows two opposing effects as temperature rises: (a) electron mobility falls because carriers collide more with the crystal lattice, and (b) the threshold voltage Vth decreases at about −1.5 mV/°C. In this beta-multiplier, the Vth drop and the subthreshold/moderate-inversion behavior make the reference current PTAT (proportional to absolute temperature): I(Vcola) goes from 4.06 µA (−40 °C) to 4.97 µA (27 °C) and 6.49 µA (125 °C). That current increase compensates the mobility loss, so f−3dB does not collapse when hot (it rises from 2.29 MHz to 4.53 MHz).
2. **Supply (VDD 1.62 V to 1.98 V).** In a circuit biased by a simple resistive divider from VDD, a 20% rise in VDD raises the current by more than 35%. The beta-multiplier instead fixes its current through the closed loop between M19, M29 and R1. For a total 360 mV change in VDD (1.62 V to 1.98 V), I(Vcola) changes only 0.39 µA (from 4.77 µA to 5.16 µA, a sensitivity of just 1.08 µA/V) and the delay tp varies less than 1.7 ns.

**Table 3. Results under temperature variation and VDD fluctuations**

| Condition | A0 | f−3dB | UGBW | I(Vcola) | Delay tp | Flash LSB | Hysteresis | DNL max | INL max |
|---|---|---|---|---|---|---|---|---|---|
| T = −40 °C (1.8 V) | 103.1 dB | 2.29 MHz | 382.5 MHz | 4.06 µA | 55.77 ns | 171.83 mV | 14.18 mV | 0.0100 LSB | 0.0097 LSB |
| T = 0 °C (1.8 V) | 102.0 dB | 2.65 MHz | 422.6 MHz | 4.59 µA | 58.39 ns | 171.91 mV | 15.14 mV | 0.0165 LSB | 0.0106 LSB |
| T = +27 °C (1.8 V) | 101.1 dB | 2.90 MHz | 438.4 MHz | 4.97 µA | 59.97 ns | 171.81 mV | 14.84 mV | 0.0075 LSB | 0.0048 LSB |
| T = +85 °C (1.8 V) | 98.1 dB | 3.61 MHz | 455.9 MHz | 5.85 µA | 63.16 ns | 171.66 mV | 15.25 mV | 0.0144 LSB | 0.0104 LSB |
| T = +125 °C (1.8 V) | 93.7 dB | 4.53 MHz | 459.7 MHz | 6.49 µA | 64.89 ns | 171.69 mV | 16.13 mV | 0.0176 LSB | 0.0129 LSB |
| VDD = 1.62 V (27 °C) | 101.7 dB | 2.41 MHz | 343.7 MHz | 4.77 µA | 60.99 ns | 171.31 mV | 13.86 mV | 0.0078 LSB | 0.0050 LSB |
| VDD = 1.71 V (27 °C) | 101.6 dB | 2.67 MHz | 395.9 MHz | 4.88 µA | 60.43 ns | 171.68 mV | 14.74 mV | 0.0181 LSB | 0.0112 LSB |
| VDD = 1.80 V (27 °C) | 101.1 dB | 2.90 MHz | 438.4 MHz | 4.97 µA | 59.97 ns | 171.81 mV | 14.84 mV | 0.0075 LSB | 0.0048 LSB |
| VDD = 1.89 V (27 °C) | 100.4 dB | 3.15 MHz | 469.3 MHz | 5.07 µA | 59.64 ns | 172.17 mV | 15.42 mV | 0.0145 LSB | 0.0145 LSB |
| VDD = 1.98 V (27 °C) | 99.5 dB | 3.41 MHz | 491.3 MHz | 5.16 µA | 59.34 ns | 171.69 mV | 14.76 mV | 0.0171 LSB | 0.0151 LSB |

### Test 4: corner mismatch (tt_mm) and Monte Carlo (mc)

Pelgrom's law, statistical dispersion in the 7 comparators and 8 resistors.

1. **Pelgrom's law.** When dopant atoms are implanted in a MOSFET channel or a poly strip, the exact number of atoms varies randomly from one device to its neighbor. The standard deviation of the threshold-voltage difference between two identical transistors is inversely proportional to the square root of their active area: σ(ΔVth) = AVT / √(W · L). For this reason the comparator uses W·L = 12.5 µm² (PMOS pair), W·L = 6 µm² (NMOS pair) and W·L = 13.6 µm² in the `res_high_po` resistors (W = 1.41, L = 9.65).
2. **Effect of mismatch on DNL.** If comparator k has a random offset +Vos,k upward and the neighbor k+1 has a random offset −Vos,k+1 downward, the step between them shrinks by (Vos,k+1 − Vos,k), whose standard deviation is √2 · σ(Vos). In Monte Carlo simulations of the single comparator the report measured σ(Vos) = 4.67 mV. This predicts a step variation σ(DNL) ≈ √2 · 4.67 mV / 171.88 mV ≈ 0.038 LSB, which the report presents as consistent with the measured data of the full flash (average maximum DNL = 0.0935 LSB, absolute worst case in 28 chips = 0.1866 LSB).
3. **Safety margin against missing codes.** The worst measured DNL (0.1866 LSB = 32.1 mV) is 2.68 times smaller than the critical limit of 0.500 LSB (85.9 mV). The report concludes that the design tolerates variations above ±6 sigma without missing codes (100% statistical yield).

**Table 4. Corner mismatch (tt_mm, ss_mm, ff_mm, sf_mm, fs_mm) and Monte Carlo (mc), statistical summary**

| Mode / mismatch corner | Samples | Mean LSB | σ(LSB) | DNL max, mean | Worst DNL | INL max, mean | Worst INL | Status (< 0.5 LSB) |
|---|---|---|---|---|---|---|---|---|
| tt_mm (typical local mismatch) | 12 | 170.70 mV | 1.78 mV | 0.1046 LSB | 0.1866 LSB | 0.0858 LSB | 0.1418 LSB | PASS (0 missing) |
| mc (global process + mismatch) | 12 | 172.97 mV | 1.63 mV | 0.0864 LSB | 0.1401 LSB | 0.0749 LSB | 0.1244 LSB | PASS (0 missing) |
| ss_mm (corner + mismatch) | 1 | 173.01 mV | 0.00 mV | 0.1247 LSB | 0.1247 LSB | 0.1247 LSB | 0.1247 LSB | PASS (0 missing) |
| ff_mm (corner + mismatch) | 1 | 172.29 mV | 0.00 mV | 0.0969 LSB | 0.0969 LSB | 0.0663 LSB | 0.0663 LSB | PASS (0 missing) |
| sf_mm (corner + mismatch) | 1 | 175.32 mV | 0.00 mV | 0.0505 LSB | 0.0505 LSB | 0.0459 LSB | 0.0459 LSB | PASS (0 missing) |
| fs_mm (corner + mismatch) | 1 | 170.22 mV | 0.00 mV | 0.0550 LSB | 0.0550 LSB | 0.0660 LSB | 0.0660 LSB | PASS (0 missing) |
| **Total, all runs** | 28 | 171.96 mV | 2.04 mV | 0.0935 LSB | 0.1866 LSB | 0.0796 LSB | 0.1418 LSB | PASS (0 missing) |

### Test 5, part A: complex waveforms 1 and 2

Dynamic tracking of a multi-harmonic composite wave and a damped chirp sweep.

**Wave 1 (0 to 4 ms): multi-harmonic composite signal.**

Vtest(t) = 0.68 + 0.44·sin(2π·350t) + 0.19·sin(2π·1050t + 0.7) + 0.11·cos(2π·2450t)

Unlike a ramp or a simple sinusoid, this signal has "double peaks" and "hanging valleys". For example, at t = 0.2 ms it falls from 0.98 V to 0.92 V without crossing any threshold; at t = 0.38 ms it rises to 1.09 V activating code 6; at t = 0.60 ms it drops to a local valley of 0.79 V going down to codes 5 and 4; and it rises again to 1.20 V at t = 0.85 ms. The stepped output curve follows the shape of the analog wave faithfully: when a local valley is smaller than one step (t = 0.2 ms or t = 1.05 ms) the code stays firm; when the valley crosses a threshold (t = 0.6 ms or t = 2.02 ms) the ADC goes down and up exactly the corresponding steps.

**Wave 2 (4 to 8 ms): chirp frequency sweep plus damped seismic oscillation.**

It combines a frequency that increases quadratically with time (like an FM radar or an ultrasonic sensor) with a decreasing exponential envelope (like the hit on an accelerometer or seismograph). In the first big lobe (t = 4.65 ms, peak of 1.41 V) the ADC reaches the maximum code 7 (111 binary). At the valley at t = 5.55 ms it drops to code 2 (010); at t = 6.15 ms it rises to code 6 (110); at t = 6.62 ms it falls quickly to code 1 (001); and as the amplitude decays from t = 7.0 to 8.0 ms it toggles between codes 2, 3, 4 and 5 at higher speed without losing synchronism.

### Test 5, part B: complex waveforms 3 and 4

A demonstration of the hysteresis filter against noise at the thresholds, and the response to a heartbeat (ECG).

**Wave 3 (8 to 12 ms): noise stress test on the thresholds (chattering test).**

It was designed to show why the ±7.4 mV hysteresis added in the decision circuit (M9/M11 of 7.2/1 vs. M10/M12 of 6/1) is valuable. The signal is parked on three steps exactly over the switching thresholds T2 (0.352 V, from 8.0 to 9.3 ms), T4 (0.695 V, from 9.3 to 10.6 ms) and T6 (1.039 V, from 10.6 to 12.0 ms). A fast noise vibration of ±4.5 mV at 6 kHz plus a slow wave of ±15 mV are added. In a comparator without hysteresis, each ±4.5 mV ripple would make the digital code toggle 12 times per millisecond (an uncontrolled flicker). Instead, the digital code stays completely flat during all the ±4.5 mV ripples and only drops one step when the deep −15 mV valley (at t = 8.95 ms, 10.25 ms and 11.58 ms) exceeds the lower hysteresis threshold.

**Wave 4 (12 to 16 ms): biomedical ECG complex (P-Q-R-S-T heartbeat).**

It simulates two complete heartbeats. In each beat the small P wave appears first (t = 12.35 ms, rising from code 1 to code 2 and back to 1), then the Q depression (t = 12.72 ms, down to code 0), followed by the explosive rise of the QRS complex (R peak at t = 12.85 ms at 1.33 V), where the ADC jumps cleanly 0 → 1 → 2 → 3 → 4 → 5 → 6 → 7 and falls back to the S valley (code 0 at t = 12.98 ms), ending with the T repolarization wave (t = 13.45 ms, reaching code 3). Not a single false intermediate code appears, thanks to the one-hot encoder with `and2b_1` cells.

## Op-amp buffer design

Source: Report 4 sections 1 and 2.

### Why an op-amp before the flash ADC

In a 3-bit flash ADC, the analog input signal must drive the inputs of 7 comparators in parallel. If a real, high-impedance sensor (for example 500 kΩ) is connected directly to the 7 comparators and to the metal track (Vtest), the input capacitance and the "kickback" (charge kicks when the comparators switch) attenuate and distort the sensor signal.

**Solution.** A two-stage CMOS operational amplifier with Miller compensation and a nulling resistor Rz (Allen & Holberg Fig. 6.3-4), configured as a unity-gain voltage follower (Vinn = Vout = Vtest). The op-amp presents an almost infinite input impedance to the sensor (node Vin_adc) and a very low output impedance (about 20 Ω) to drive the 7 flash ADC comparators quickly and firmly.

### Executive summary of the 8 tests

| # | Test | Schematic / bench | Measured result in SKY130 | Design goal | Status |
|---|---|---|---|---|---|
| 1 | Open loop: DC gain, GBW, phase margin vs. CL and PVT | `tb_opamp.sch` (`opamp.sch`) | A0 = 75.58 dB (6006 V/V); GBW = 10.90 MHz, PM = 80.0°; PM > 51.6° up to CL = 5.0 pF | A0 > 60 dB; GBW ≥ 10 MHz; PM > 60° (CL = 1 pF) | PASS |
| 2 | DC follower (closed loop): linear range and error at T1..T7 | `tb_opamp_seguidor.sch` | Linear range 0.02 V to 1.45 V; error between T2..T7: −79 µV to +27 µV; error at T1 (0.172 V): +1.24 mV | Cover T1..T7 (0.172 to 1.203 V); error < 5 mV | PASS |
| 3 | Common-mode rejection CMRR(f) and supply rejection PSRR(f) | `tb_opamp.sch` (AC diff/cm/vdd) | CMRR(DC) = 81.06 dB (79.1 dB at 1 MHz); PSRR(DC) = 96.61 dB (60.6 dB at 1 MHz) | CMRR > 70 dB; PSRR > 70 dB | PASS |
| 4 | Closed-loop transient: slew rate, settling and overshoot | `tb_opamp_seguidor.sch` (pulse 0.172 ↔ 1.203 V) | SR+ = 8.97 V/µs, SR− = 9.24 V/µs; ts(1%) = 123.3 ns, ts(0.1%) = 127.0 ns; overshoot = 0.33%, BW_CL = 13.11 MHz | SR > 5 V/µs; ts(1%) < 200 ns; overshoot < 5% | PASS |
| 5 | Thermal and flicker (1/f) noise referred to input (.noise) | `tb_opamp.sch` and `tb_opamp_seguidor.sch` | Thermal floor at 1 MHz: 52.2 nV/√Hz; follower RMS noise (1 Hz to 100 MHz): 242.4 µV_RMS (0.0014 LSB) | Vn_RMS ≪ 1 LSB (1 LSB = 171.9 mV) | PASS |
| 6 | High-impedance sensor isolation (Rs = 500 kΩ, 50 kHz, Cbus = 2 pF) | `flash_adc.sch` vs. `flash_adc_sin_opamp.sch` | WITH op-amp: RMS error = 3.64 mV; WITHOUT op-amp: RMS error = 142.14 mV (39 times less error thanks to the op-amp) | Isolate the sensor and remove the RC drop | PASS |
| 7 | Integrated op-amp + ADC system: PVT (9 corners, T, VDD) and MC | `flash_adc.sch` (39 SPICE runs) | Nominal: DNL = 0.0000 LSB, INL = 0.0001 LSB; worst PVT: DNL = 0.0455 LSB, INL = 0.0455 LSB; worst MC (20 seeds): DNL = 0.188 LSB | abs(DNL) < 0.5 LSB; abs(INL) < 0.5 LSB; 100% monotonic | PASS |
| 8 | Integrated system dynamics: SINAD/ENOB and 4 complex waves | `flash_adc.sch` and `flash_adc_ondas.sch` | Sine at 25 kHz: SINAD = 18.55 dB; ENOB = 2.79 bits (of 3.0 ideal); 4 complex waves quantized without failures | ENOB > 2.7 bits; no missing codes | PASS |

### Files created and integrated (original `comparador` project)

- `opamp.sch` and `opamp.sym`: hierarchical schematic and symbol of the two-stage Miller op-amp (7 MOSFETs + Rz = 5 kΩ + Cc = 1 pF + beta-multiplier).
- `tb_opamp.sch`: open-loop test bench (.op, .dc, Bode .ac, CMRR(f), PSRR(f) and .noise spectrum).
- `tb_opamp_seguidor.sch`: closed-loop test bench as a unity follower (DC sweep 0 to 1.8 V, transient step for SR/ts, and closed-loop Bode).
- `flash_adc.sch`: the complete integrated system (source V2 → Vin_adc → op-amp buffer instance x17 → Vtest → 7 comparators → 3-bit encoder).
- `flash_adc_ondas.sch`: the integrated op-amp + flash ADC system tested with the 4 complex signals (multi-harmonic, seismic chirp, hysteresis and ECG).
- `flash_adc_sin_opamp.sch`: backup of the original flash ADC without the buffer, for direct comparison of sensor isolation.
- `correr_pruebas_opamp_flash.py` and `generar_informe_opamp_flash.py`: scripts that run the 62 SPICE simulations and generate the PDF report.

### Internal architecture (Allen & Holberg Fig. 6.3-4)

1. **Bias** (x1, `beta_multiplier.sym`). Generates Iref = 5.11 µA independent of VDD (nbias = 0.646 V, pbias = 0.701 V) to set all the op-amp currents.
2. **Stage 1: PMOS LVT differential pair (M1, M2) + mirror (M3, M4).** M5 delivers Itail = 9.80 µA (4.90 µA per branch). It uses `pfet_01v8_lvt` with body = Vtail to get an input range from 0.02 V to 1.45 V (covers T1..T7). Stage 1 gain: Av1 = gm1 / (gds2 + gds4) ≈ 86.2 V/V.
3. **Stage 2: NMOS common-source (M6) + active load (M7).** M6 (W/L = 24/1) and M7 (W/L = 48/1) carry ID = 19.80 µA. It satisfies Allen's rule, Eq. 6.3-14: (W/L)6 / (W/L)4 = 2 · (W/L)7 / (W/L)5 = 4, which gives an almost zero systematic offset (+90 µV). Stage 2 gain: Av2 = −gm6 / (gds6 + gds7) ≈ −69.7 V/V.
4. **Miller compensation with nulling resistor (R1 = 5 kΩ, C1 = 1 pF).** Separates the poles and moves the zero from the right half plane (RHP) to the left half plane (LHP) to cancel p2, giving a phase margin of 80.0°.

**Sizing and simulated DC operating point** (tt, 27 °C, VDD = 1.8 V, Vcm = 0.7 V)

| Device | SKY130 model | W / L (µm) | ID (µA) | gm (µS) | VGS (V) | VDS (V) | VDS,sat (V) | Region / role |
|---|---|---|---|---|---|---|---|---|
| M1 (Vinn −) | `pfet_01v8_lvt` | 25 / 1 | 4.90 | 70.62 | 0.512 | 0.568 | 0.095 | SAT, differential pair (−) |
| M2 (Vinp +) | `pfet_01v8_lvt` | 25 / 1 | 4.90 | 70.62 | 0.512 | 0.568 | 0.095 | SAT, differential pair (+) |
| M3 (mirror) | `nfet_01v8` | 6 / 1 | 4.90 | 87.33 | 0.643 | 0.643 | 0.087 | SAT, diode-connected active load |
| M4 (stage 1 out) | `nfet_01v8` | 6 / 1 | 4.90 | 87.33 | 0.643 | 0.643 | 0.087 | SAT, stage 1 output (V1_out) |
| M5 (stage 1 tail) | `pfet3_01v8` | 24 / 1 | 9.80 | 117.16 | 1.099 | 0.588 | 0.113 | SAT, stage 1 tail source |
| M6 (stage 2 driver) | `nfet_01v8` | 24 / 1 | 19.80 | 355.10 | 0.643 | 0.392 | 0.089 | SAT, stage 2 amplifier |
| M7 (stage 2 load) | `pfet3_01v8` | 48 / 1 | 19.80 | 237.41 | 1.099 | 1.407 | 0.112 | SAT, stage 2 current source |
| R1 (Miller Rz) | `res_high_po` | W = 1.41, L = 19.3 | 0.00 | R = 5.0 kΩ | n/a | n/a | n/a | Nulling resistor for the RHP zero (report lists 0.000 V across it) |
| C1 (Miller Cc) | `cap_mim_m3_1` | W = 22, L = 22 | 0.00 | C = 0.985 pF | n/a | n/a | n/a | Miller capacitor, V1_out to Vout (report lists 0.251 V across it) |
| x1 (bias) | `beta_multiplier` | integrated | 11.36 | Iref = 5.11 µA; nbias = 0.646 V; pbias = 0.701 V | n/a | n/a | n/a | Self-biased PTAT reference |

**Why saturation matters** (|VDS| > VDS,sat). In saturation each MOSFET behaves like a voltage-controlled current source with high output resistance (ro). All 7 transistors have |VDS| ≫ VDS,sat (between 4 and 12 times larger). This keeps the total gain A0 = Av1 · Av2 = 86.2 × 69.7 = 6006 V/V (75.58 dB) high across all PVT corners.

## Op-amp characterization

Source: Report 4, tests 1 to 5.

### Test 1A: frequency response (Bode) and stability vs. load capacitance CL

Effect of the load capacitance CL (0.21 pF, 0.98 pF, 1.95 pF and 5.04 pF) on GBW and phase margin.

| Load case | MIM cap | CL total | DC gain A0 | Pole f−3dB | GBW | Phase margin PM | Gain margin GM |
|---|---|---|---|---|---|---|---|
| CL = 0.21 pF (light load) | 0.21 pF | 0.21 pF | 75.58 dB (6006 V/V) | 1.84 kHz | 11.17 MHz | 89.63° | +22.74 dB |
| CL = 0.98 pF (nominal: 7 comparators + track) | 0.98 pF | 0.98 pF | 75.58 dB (6006 V/V) | 1.84 kHz | 10.90 MHz | 79.99° | +29.13 dB |
| CL = 1.95 pF (2× nominal) | 1.95 pF | 1.95 pF | 75.58 dB (6006 V/V) | 1.83 kHz | 10.30 MHz | 70.08° | +32.82 dB |
| CL = 5.04 pF (5× heavy load) | 5.04 pF | 5.04 pF | 75.58 dB (6006 V/V) | 1.80 kHz | 8.37 MHz | 51.61° | +38.78 dB |

**How to read it.** The phase margin (PM) measures how many degrees are left before −180° when the gain crosses 0 dB (at the GBW frequency). If PM ≤ 0° the op-amp oscillates. At the nominal load (CL = 0.98 pF), PM = 79.99° (excellent damping, no overshoot). Even if the capacitive load rises 5 times to CL = 5.04 pF, the second pole p2 = gm6 / (2π · CL) moves to a lower frequency but PM is still 51.61° (> 45°), so it never oscillates.

### Test 1B: PVT robustness of the open-loop op-amp (9 corners, temperature and VDD)

Verification of supply current IDD, systematic offset Vos, gain A0, GBW and phase margin in the PVT conditions (CL = 0.98 pF).

| Sweep / case | Corner | Temp | VDD | IDD total | Offset Vos | Gain A0 | f−3dB | GBW | Phase margin |
|---|---|---|---|---|---|---|---|---|---|
| Process | tt | 27 °C | 1.80 V | 40.96 µA | +90.2 µV | 75.58 dB (6006 V/V) | 1.84 kHz | 10.90 MHz | 79.99° |
| Process | ss | 27 °C | 1.80 V | 41.56 µA | +100.5 µV | 75.91 dB (6241 V/V) | 1.81 kHz | 11.19 MHz | 79.92° |
| Process | sf | 27 °C | 1.80 V | 40.11 µA | +54.5 µV | 75.72 dB (6107 V/V) | 1.81 kHz | 10.94 MHz | 79.81° |
| Process | fs | 27 °C | 1.80 V | 41.78 µA | +137.1 µV | 74.71 dB (5435 V/V) | 1.98 kHz | 10.67 MHz | 80.28° |
| Process | ff | 27 °C | 1.80 V | 40.37 µA | +79.6 µV | 75.14 dB (5714 V/V) | 1.87 kHz | 10.58 MHz | 80.09° |
| Process | hh | 27 °C | 1.80 V | 35.02 µA | +92.7 µV | 75.41 dB (5888 V/V) | 1.46 kHz | 8.48 MHz | 80.78° |
| Process | ll | 27 °C | 1.80 V | 49.36 µA | +87.5 µV | 75.73 dB (6110 V/V) | 2.39 kHz | 14.40 MHz | 78.84° |
| Process | ss_hh | 27 °C | 1.80 V | 35.51 µA | +103.3 µV | 75.73 dB (6111 V/V) | 1.44 kHz | 8.69 MHz | 80.74° |
| Process | ff_ll | 27 °C | 1.80 V | 48.60 µA | +77.2 µV | 75.27 dB (5796 V/V) | 2.44 kHz | 13.95 MHz | 78.99° |
| Temperature | tt | −40 °C | 1.80 V | 33.87 µA | +87.4 µV | 75.82 dB (6179 V/V) | 1.79 kHz | 10.92 MHz | 79.19° |
| Temperature | tt | 0 °C | 1.80 V | 37.98 µA | +88.9 µV | 75.70 dB (6094 V/V) | 1.80 kHz | 10.83 MHz | 79.72° |
| Temperature | tt | 85 °C | 1.80 V | 47.81 µA | +95.5 µV | 75.06 dB (5659 V/V) | 2.01 kHz | 11.28 MHz | 80.45° |
| Temperature | tt | 125 °C | 1.80 V | 52.86 µA | +103.1 µV | 74.37 dB (5223 V/V) | 2.24 kHz | 11.62 MHz | 80.79° |
| Supply voltage | tt | 27 °C | 1.62 V | 39.46 µA | +78.2 µV | 74.93 dB (5578 V/V) | 1.93 kHz | 10.64 MHz | 79.64° |
| Supply voltage | tt | 27 °C | 1.71 V | 40.21 µA | +84.3 µV | 75.28 dB (5802 V/V) | 1.88 kHz | 10.77 MHz | 79.82° |
| Supply voltage | tt | 27 °C | 1.89 V | 41.70 µA | +95.8 µV | 75.84 dB (6194 V/V) | 1.80 kHz | 11.02 MHz | 80.15° |
| Supply voltage | tt | 27 °C | 1.98 V | 42.44 µA | +101.2 µV | 76.09 dB (6369 V/V) | 1.77 kHz | 11.13 MHz | 80.31° |

Corner Bode readouts: tt A0 = 75.6 dB, GBW = 10.9 MHz, PM = 80.0°; ss 75.9 dB, 11.2 MHz, 79.9°; ff 75.1 dB, 10.6 MHz, 80.1°; ss_hh 75.7 dB, 8.7 MHz, 80.7°; ff_ll 75.3 dB, 13.9 MHz, 79.0°. The thermal self-compensation plot tracks GBW (MHz), IDD/5 and PM/7 from −40 °C to +125 °C.

**PVT robustness conclusion.** The GBW barely changes with temperature (10.92 MHz at −40 °C vs. 11.62 MHz at +125 °C) because the beta-multiplier is a PTAT source (its current rises smoothly with temperature, from 33.9 µA to 52.9 µA), compensating the carrier-mobility drop as the chip heats up. Over ±10% variations in VDD (1.62 V to 1.98 V), the current IDD changes only ±3.6% and the phase margin stays pinned at 80.0° ± 0.35°.

### Test 2: closed-loop follower (Vinn = Vout), DC linear range and accuracy at T1..T7

DC sweep from 0 V to 1.8 V in corners tt, ss and ff, and static error at the 7 flash ADC thresholds.

**Static accuracy of the op-amp follower at the 7 thresholds** (1 LSB = 171.88 mV)

| Flash ADC threshold | Ideal voltage | Vout in tt | Error in tt | Error in ss | Error in ff | Error in LSB (tt) | Affects the ADC? |
|---|---|---|---|---|---|---|---|
| T1 (1/8 · Vref) | 0.1719 V | 0.17314 V | +1.24 mV | +209.6 µV | +4.86 mV | +0.00720 LSB | NO (< 0.008 LSB) |
| T2 (2/8 · Vref) | 0.3438 V | 0.34379 V | −14.8 µV | −31.9 µV | +43.1 µV | −0.00009 LSB | NO (< 0.008 LSB) |
| T3 (3/8 · Vref) | 0.5156 V | 0.51556 V | −38.3 µV | −51.0 µV | −24.6 µV | −0.00022 LSB | NO (< 0.008 LSB) |
| T4 (4/8 · Vref) | 0.6875 V | 0.68744 V | −55.4 µV | −67.1 µV | −43.0 µV | −0.00032 LSB | NO (< 0.008 LSB) |
| T5 (5/8 · Vref) | 0.8594 V | 0.85933 V | −70.0 µV | −79.3 µV | −59.4 µV | −0.00041 LSB | NO (< 0.008 LSB) |
| T6 (6/8 · Vref) | 1.0312 V | 1.03112 V | −78.6 µV | −74.4 µV | −72.3 µV | −0.00046 LSB | NO (< 0.008 LSB) |
| T7 (7/8 · Vref) | 1.2031 V | 1.20313 V | +27.1 µV | +0.57 mV | −69.6 µV | +0.00016 LSB | NO (< 0.008 LSB) |

**Why the error is only microvolts between T2 and T7 and +1.24 mV at T1.** In unity-gain closed loop, the static error is Vout − Vinp ≈ −Vos − Vinp/A0. With A0 = 6006 V/V and Vos = +90 µV, between T2 (0.344 V) and T7 (1.203 V) the op-amp copies the input with an error smaller than 80 microvolts (0.00046 LSB). Near ground (T1 = 0.172 V), the NMOS output transistor M6 has VDS = 0.172 V (approaching VDS,sat = 0.089 V), so the gain drops slightly and the error rises to +1.24 mV (0.0072 LSB), which is still 138 times smaller than one ADC step (171.88 mV).

Plot readouts: the follower's DC transfer follows the ideal line Vout = Vinp over the linear range, and the error plot uses a ±5 mV (±0.03 LSB) limit over the T1..T7 window (0.172 to 1.203 V).

### Tests 3 and 5: CMRR(f), PSRR(f) and noise spectrum (.noise)

Immunity to common-mode and VDD-supply disturbances, and thermal plus flicker (1/f) noise.

| Parameter | Symbol | Value at DC / low freq. | Value at 100 kHz | Value at 1 MHz | Practical meaning for the flash ADC |
|---|---|---|---|---|---|
| Common-mode rejection | CMRR(f) | 81.06 dB (11,292×) | 81.01 dB | 79.05 dB | Keeps accuracy even if Vinp rises from 0.17 V to 1.20 V |
| Supply rejection | PSRR(f) | 96.61 dB (67,670×) | 79.82 dB | 60.56 dB | A 50 mV ripple on the digital VDD is reduced to < 50 µV |
| Input noise density | vn(f) | 4443 nV/√Hz (10 Hz); 642 nV/√Hz (1 kHz) | 100.1 nV/√Hz | 52.19 nV/√Hz | Low 1/f noise thanks to large M1, M2 (W = 25 µm, L = 1 µm) |
| Total follower RMS noise | Vn,out,RMS | Band 1 Hz to 100 MHz: 242.43 µV_RMS = 0.00141 LSB_RMS | | | 709 times smaller than 1 LSB (171.88 mV): no false triggers |

- **CMRR (81.06 dB).** When the follower copies a signal that rises from 0.17 V to 1.20 V, both inputs (Vinp and Vinn) rise together by more than 1 V. A CMRR of 81 dB means that changing the common-mode voltage by 1 V barely shifts the offset: 1 V / 11,292 ≈ 88 µV.
- **PSRR (96.61 dB).** In Tiny Tapeout the VDD = 1.8 V supply usually carries digital clock noise. With 96.6 dB at DC and 60.6 dB at 1 MHz, the op-amp blocks that noise.
- **Flicker (1/f) and thermal noise.** At low frequency 1/f noise dominates (oxide traps in the MOSFET, the slope falling in the right-hand plot); above about 500 kHz only the flat thermal noise floor remains (about 49 nV/√Hz in the report's text; the table gives 52.19 nV/√Hz at 1 MHz). Integrated up to 100 MHz, the total noise at Vtest is only 0.242 mV_RMS.
- **Plot readouts.** CMRR(f) is 81.1 dB at DC and PSRR(f) is 96.6 dB at DC, both against a 70 dB design goal; the input noise density plot marks the thermal floor at 1 MHz = 52.2 nV/√Hz.

### Test 4: closed-loop transient response (slew rate, settling time and small signal)

Large-signal step (0.172 V ↔ 1.203 V), small-signal step (40 mV, 680 → 720 mV) and closed-loop bandwidth.

**Summary of transient metrics** (CL = 0.98 pF)

| Dynamic parameter | Measured value | Formula / origin |
|---|---|---|
| Slew rate, rising (SR+) | 8.97 V/µs | ID5 / Cc = 9.8 µA / 0.985 pF |
| Slew rate, falling (SR−) | 9.24 V/µs | Symmetric (ID6 = 2 · ID5 = 19.8 µA) |
| Settling time ts (to 1%) | 123.3 ns | Jump T1 → T7 (1.031 V) |
| Settling time ts (to 0.1%) | 127.0 ns | Error < 1 mV in 127 ns |
| Large-signal overshoot | 0.33 % (3.4 mV) | No oscillation (0 cycles) |
| Small-signal rise time | 25.0 ns (10–90%) | tr ≈ 0.35 / f−3dB,CL |
| Closed-loop bandwidth | 13.11 MHz | 0.000 dB peaking (PM = 80.0°) |

- **Large-signal step** (1.031 V). When the input jumps from T1 (0.172 V) to T7 (1.203 V), the differential pair M1-M2 saturates completely and the whole tail current ID5 = 9.80 µA charges the Miller capacitor Cc = 0.985 pF. This produces a straight ramp whose maximum slope is the slew rate: SR = ID5 / Cc ≈ 9.9 V/µs (measured: 8.97 V/µs rising and 9.24 V/µs falling). The voltage settles to 1% in just 123.3 ns.
- **Small-signal step** (40 mV). For small changes the op-amp operates in its linear exponential zone with rise time tr = 25.0 ns and 0.0% overshoot, confirming that the 80° phase margin gives a dynamically clean response without bounce.
- **Closed-loop Bode.** The −3 dB point is at 13.11 MHz with 0.00 dB peaking.

## Integrated op-amp and flash ADC

Source: Report 4, tests 6 to 8.

### Test 6: high-impedance sensor isolation (with vs. without op-amp)

A real sensor with Rsensor = 500 kΩ at 50 kHz drives the capacitive bus of the flash ADC (Cbus = 2 pF + 7 comparators).

| Metric at the Vtest node of the flash ADC | WITHOUT op-amp buffer (direct) | WITH op-amp buffer (instance x17) | Improvement from the op-amp |
|---|---|---|---|
| Peak-to-peak input amplitude (Vsen_raw) | 1.190 Vpp (0.100 V to 1.290 V) | 1.190 Vpp (0.100 V to 1.290 V) | Same test signal |
| Amplitude received by the 7 comparators | 1.123 Vpp (attenuated + delayed) | 1.180 Vpp (faithful to the sensor) | Removes the RC amplitude drop |
| RMS tracking error (Vtest vs. sensor) | 142.14 mV_RMS (0.827 LSB_RMS) | 3.64 mV_RMS (0.021 LSB_RMS) | 39.0 times less RMS error |
| Maximum instantaneous error, \|Vtest − Vsen_raw\| | 198.75 mV (1.156 LSB of error) | 10.75 mV (0.063 LSB of error) | 18.5 times less peak error |
| Capacitive load seen by the sensor | Sees Cbus = 2 pF + 7 comparators (fc = 159 kHz) | Sees only the gate of M2 (about 15 fF) | More than 130 times less capacitive load |

**What this test shows and why it justifies the op-amp.** Many real sensors (biomedical ECG electrodes, photodiodes, high-resistance resistive dividers, chemical sensors) have internal resistances of hundreds of kilo-ohms (for example Rs = 500 kΩ). If such a sensor is connected directly to the bus of the 7 comparators, a low-pass RC filter forms that delays and flattens the wave, producing an error of up to 198.75 mV (more than one full digital code of error). With the unity-gain op-amp follower in between, the sensor sees only the tiny PMOS gate of M2, while the op-amp output stage (M6-M7) supplies all the current needed to charge the 7 comparators and the bus, with an RMS error of just 3.64 mV (0.021 LSB).

### Test 7: integrated system (op-amp + 3-bit flash ADC), PVT and Monte Carlo

DNL and INL of the complete system in 9 corners, 5 temperatures, 5 VDD voltages and 20 Monte Carlo runs. The thresholds are V(Vin_adc) readouts (the LSB column is in mV).

| Case / condition | VT1 | VT2 | VT3 | VT4 | VT5 | VT6 | VT7 | LSB (mV) | DNL max | INL max |
|---|---|---|---|---|---|---|---|---|---|---|
| Nominal (tt, 27 °C, 1.8 V) | 178.8 | 350.9 | 523.0 | 695.1 | 867.1 | 1039.2 | 1211.3 | 172.09 | 0.0000 | 0.0001 |
| Corner ss (slow-slow) | 178.8 | 350.8 | 522.9 | 695.0 | 867.1 | 1039.1 | 1211.2 | 172.07 | 0.0000 | 0.0001 |
| Corner sf (slow-fast) | 178.8 | 350.9 | 523.0 | 695.1 | 867.2 | 1039.3 | 1207.9 | 171.52 | 0.0171 | 0.0171 |
| Corner fs (fast-slow) | 178.8 | 350.9 | 523.0 | 695.1 | 867.1 | 1039.2 | 1211.3 | 172.09 | 0.0001 | 0.0001 |
| Corner ff (fast-fast) | 175.7 | 351.9 | 524.0 | 696.1 | 866.9 | 1037.2 | 1209.3 | 172.27 | 0.0231 | 0.0231 |
| Corner hh (high R/C) | 178.8 | 350.9 | 523.0 | 695.1 | 867.2 | 1039.3 | 1211.4 | 172.10 | 0.0000 | 0.0001 |
| Corner ll (low R/C) | 178.8 | 350.9 | 522.9 | 695.0 | 867.1 | 1039.2 | 1210.9 | 172.02 | 0.0020 | 0.0020 |
| Corner ss_hh (slow extreme) | 178.8 | 350.8 | 522.9 | 695.0 | 867.1 | 1039.2 | 1211.2 | 172.08 | 0.0001 | 0.0001 |
| Corner ff_ll (fast extreme) | 176.2 | 353.9 | 523.3 | 696.9 | 869.0 | 1041.1 | 1210.8 | 172.44 | 0.0309 | 0.0309 |
| Temp = −40 °C (industrial) | 178.8 | 350.9 | 523.1 | 695.2 | 867.3 | 1039.5 | 1209.7 | 171.82 | 0.0093 | 0.0093 |
| Temp = 0 °C | 178.8 | 350.9 | 523.0 | 697.0 | 869.1 | 1041.2 | 1207.7 | 171.49 | 0.0292 | 0.0292 |
| Temp = +85 °C | 178.8 | 350.9 | 522.9 | 695.0 | 867.1 | 1039.2 | 1211.2 | 172.08 | 0.0001 | 0.0002 |
| Temp = +125 °C (automotive) | 171.7 | 353.3 | 525.4 | 697.5 | 869.6 | 1041.6 | 1213.7 | 173.66 | 0.0455 | 0.0455 |
| Supply VDD = 1.62 V (−10%) | 178.8 | 351.1 | 523.4 | 695.7 | 868.0 | 1040.3 | 1207.0 | 171.37 | 0.0274 | 0.0274 |
| Supply VDD = 1.98 V (+10%) | 178.8 | 350.7 | 522.7 | 694.6 | 866.5 | 1038.5 | 1210.4 | 171.94 | 0.0001 | 0.0001 |
| MC tt_mm (10 seeds: mean / max) | 178.1 | 346.9 | 520.9 | 692.6 | 865.7 | 1037.0 | 1207.2 | 171.52 | 0.109 / 0.188 | 0.102 / 0.188 |
| MC mc (10 seeds: mean / max) | 178.9 | 349.2 | 523.2 | 695.1 | 867.7 | 1038.1 | 1212.3 | 172.23 | 0.090 / 0.165 | 0.077 / 0.165 |

**Conclusion of Test 7.** With the op-amp connected as a buffer in front of the flash ADC, the nominal linearity is virtually perfect: DNL = 0.00004 LSB and INL = 0.00008 LSB. Across all PVT corners (−40 to 125 °C, 1.62 to 1.98 V, 9 corners) the worst DNL/INL is just 0.0455 LSB (less than 1/10 of the 0.5 LSB limit). Across the 20 Monte Carlo runs with simultaneous random mismatch in the op-amp and the 7 comparators, the worst case is 0.188 LSB (< 0.5 LSB: 0 missing codes).

### Test 8: dynamic performance of the integrated system (SINAD/ENOB and 4 complex waves)

Sinusoidal quantization at 25 kHz (SINAD = 18.55 dB, ENOB = 2.79 bits) and 4 waveforms in `flash_adc_ondas.sch`.

- **Sine at 25 kHz** through the complete system (op-amp buffer + flash ADC): the buffer output Vtest follows the input with an RMS error of 2.73 mV, and the reconstructed 3-bit digital staircase gives SINAD = 18.55 dB and ENOB = 2.79 bits.
- **Meaning of SINAD and ENOB.** An ideal N = 3 bit ADC with no analog error has a theoretical maximum quantization signal-to-noise ratio of SNR_ideal = 6.02 · N + 1.76 = 19.82 dB. The complete system (op-amp buffer + 7 comparators + digital encoder) reaches SINAD = 18.55 dB at 25 kHz, equivalent to an effective number of bits ENOB = (18.55 − 1.76) / 6.02 = 2.79 real bits out of the 3.00 theoretical ones.
- **Four complex waveforms** (the same four as in Test 5 of the flash ADC verification): wave 1 (0 to 4 ms) multi-harmonic asymmetric, wave 2 (4 to 8 ms) damped seismic chirp, wave 3 (8 to 12 ms) staircase with hysteresis noise, wave 4 (12 to 16 ms) ECG P-Q-R-S-T pulse. All were followed and digitized without failures.

## Reproducing the tests

Source: Report 3 section 9 and Reports 2 and 4 (file guides).

These steps apply to the original `comparador` project (the test benches are not part of this repository).

1. **Step 1: always enter from the `comparador` folder.** Open a Linux terminal and `cd` into it. That folder already has the `xschemrc` that automatically loads the sky130B models and symbols.
2. **Step 2: DNL, INL and ADC ladder test.** Run `xschem flash_adc.sch`. If it was already open, use File → Reload. Click "Netlist" at the top right and then "Simulate". When the simulation ends, 2 ngspice windows open with the ADC ladder (code vs. vtest) and the 3 bits (B2, B1, B0), and the ngspice console prints the exact values of `lsb`, `dnl1..dnl6` and `inl2..inl6`. Also, Ctrl + left click on the red "load waves" button above the circuit draws the plots inside the two upper boxes of the schematic.
3. **Step 3: watch the 4 complex waves live in xschem.** Run `xschem flash_adc_ondas.sch` and press "Netlist" → "Simulate". That schematic already has the 4 complex waves (multi-harmonic, seismic chirp, noise over thresholds and ECG pulse) injected in source V2, and it automatically opens the plot comparing the analog input wave against the reconstructed digital code.
4. **Step 4: change transistor corners (tt, ss, sf, fs, ff), resistor corners (hh, ll, ss_hh, ff_ll) or mismatch/Monte Carlo (tt_mm, mc).** Inside `flash_adc.sch` or `tb_comparador_sym.sch`, click the box called "CORNER", press the `q` key, and change `corner=ss` to the corner you want to test (for example `corner=hh`, `corner=ll`, `corner=tt_mm` or `corner=mc`). Press OK and run "Netlist" → "Simulate" again.
5. **Step 5: measure bandwidth (Bode .ac) and delay (tp) of one comparator.** Run `xschem tb_comparador_sym.sch`. The file `codigos_ngspice.txt` has ready-made code blocks to copy and paste into the `code_shown` (s1) box:
   - Section 1 measures hysteresis.
   - Section 3 measures differential gain and offset.
   - Section 4 plots the Bode diagram (A0, f−3dB and UGBW).
   - Section 5 classifies all transistors as SAT / TRIODE / CUTOFF.
   - Sections 6 and 7 measure DNL/INL and the PVT sweep.

Other notes from the reports:

- Schematics from Report 2 lived in a `proyectos/comparador/` folder: `comparador.sch/.sym`, `beta_multiplier.sch/.sym`, `tb_comparador_sym.sch`, `flash_adc.sch`. The simulation codes are in `codigos_ngspice.txt` in the same folder. Simulator: ngspice-47+ (the one launched by xschem), corner tt unless stated.
- The op-amp reports were generated by `correr_pruebas_opamp_flash.py` (runs the 62 SPICE simulations) and `generar_informe_opamp_flash.py` (builds the PDF).

## Conclusions

From Report 3 section 9 (general engineering conclusions for the comparator and the 3-bit flash ADC), plus the conclusions stated in Reports 2 and 4.

1. **Full robustness of the rail-to-rail comparator with integrated beta-multiplier.** Removing transistor M19 under the decision latch fixed at the root the voltage-margin problem between stages 2 and 3, letting all active transistors operate comfortably in saturation from 0 V to 1.8 V. Including the beta-multiplier with start-up circuit made the comparator independent of external ideal sources and gave outstanding immunity to VDD fluctuations (±3.9% current variation for a 20% change in VDD).
2. **Optimal balance between speed, gain and hysteresis.** The comparator reaches open-loop gain A0 = 101.08 dB, cut-off frequency f−3dB = 2.90 MHz (between 2.38 MHz in ss_hh and 3.63 MHz in ff_ll) and unity-gain frequency UGBW = 438.4 MHz. Sizing the latch cross-coupled transistors at W = 7.2 µm against W = 6.0 µm in the diodes (alpha = 1.20) gave a symmetric hysteresis window of ±7.4 mV that completely blocked ±4.5 mV noise ripples over the thresholds without degrading ADC resolution (it is less than 4.5% of 1 LSB = 171.88 mV).
3. **Static linearity (DNL and INL) verified under real fabrication mismatch (Monte Carlo).** In the global corners (tt, ss, ff, hh, ll), DNL and INL are below 0.018 LSB because of the geometric cancellation in the resistive divider. The statistical corner-mismatch test (tt_mm) and the full Monte Carlo (mc) evaluated the real impact of Pelgrom's law on the 7 comparators and the 8 `res_high_po` resistors (W = 1.41, L = 9.65). The typical maximum DNL under mismatch is 0.0935 LSB and the extreme worst case over 28 realizations was 0.1866 LSB (with worst INL of 0.1418 LSB), meeting the |DNL| < 0.500 LSB criterion with a margin of almost 3 times, which guarantees zero missing codes.
4. **Dynamic performance of the thermometer → one-hot → binary encoder.** Tests with the 4 complex waves (multi-harmonic, damped chirp, noise stress on the thresholds, and the ECG complex) confirmed that the transition detector with `and2b_1` gates and the binary adder with `or4_1` gates faithfully reconstruct any waveform between 0 V and 1.5 V without bubble errors (sparkle codes) or dynamic glitches.
5. **Recommendation for the layout stage in Tiny Tapeout.** If silicon area in the analog tile is critical, the `beta_multiplier.sym` block, which is currently instantiated inside each of the 7 comparators, can be extracted into a single shared instance at the top level (`flash_adc.sch`), distributing the `nbias` and `pbias` lines to the 7 comparators. This saves the area of 6 resistors of 11.3 kΩ and 42 transistors.

Additional conclusions stated elsewhere in the reports:

- **Comparator as an amplifier (Report 2).** The comparator is not suitable as the sample-and-hold amplifier; the S/H needs a compensated OTA (two-stage Miller or folded cascode, PM ≥ 60°) and the comparator goes after it.
- **Op-amp buffer (Report 4).** All 8 op-amp and integrated-system tests meet their design goals (see the executive summary table above).

## Open items

Pending work listed in Report 2 section 7:

- Design the compensated OTA for the sample-and-hold (reusing the beta-multiplier) and measure its phase margin.
- Monte Carlo mismatch (corner tt_mm) of the comparators, which is what affects the flash ADC the most.
- Generate Vref on chip and verify its PVT variation (in this test it is an ideal source).
- Sensitivity of Iref to temperature (ngspice does not simulate the TC of `xhigh_po`); evaluate `high_po` or compensation.
- Decide the final hysteresis of the latch: useful against noise in the ADC, but it prevents measuring Av/Bode directly.

## Differences between the reports

This section is an editorial note, not part of the source PDFs. The four reports were written at different stages of the design, so some values and design details differ. Each section above reports its own source's numbers.

- **Hysteresis.** Report 1 characterizes a comparator with no hysteresis (Vos = −68.93 µV, f−3dB = 1.44 MHz for the full 4-stage chain, tp = 16.67 ns at ±10 mV overdrive). Report 2 gives both versions: with hysteresis (latch 7.2/6, about ±7.3 mV) and without (W = 6, f−3dB = 2.78 MHz, Vos about −30 µV). Report 3 uses the version with hysteresis (±7.4 mV, f−3dB = 2.90 MHz in tt, tp about 55 to 68 ns because part of the input step is consumed by the hysteresis).
- **Transistor M19.** Report 1 keeps M19 and resizes it from 18/18 to 12/0.5. Reports 2 and 3 remove M19 (the latch goes directly to GND).
- **Reference ladder.** Report 1 evaluates steps at Vref,k = k · 0.225 V (0.225 V to 1.575 V). Reports 2 to 4 use the ladder with Vref = 1.375 V (LSB = 171.875 mV, thresholds 0.172 V to 1.203 V).
- **Beta-multiplier resistor.** Report 2 lists `xhigh_po` W = 0.69, L = 3.6 (about 11.3 kΩ) in the sizing table and gives other geometries for the same value; Report 3 lists W = 2.85, L = 15.72 for the 11.3 kΩ resistor.
- **Numbers inside Report 3.** The text of section 2 quotes T1 switching at 179.52 mV and 164.30 mV and electrical centers of 171.91, 343.62, 515.05, 686.99, 858.95, 1030.78 and 1201.96 mV; the table of the same section lists 179.18 mV, 163.95 mV and different centers (171.56, 342.55, 515.76, 687.37, 858.35, 1031.97 and 1203.15 mV). The executive summary quotes an LSB variation of 0.14 mV over temperature, while Table 3 lists LSB values from 171.66 mV to 171.91 mV.
- **Noise floor in Report 4.** The explanatory text says about 49 nV/√Hz for the thermal floor; the table and plot give 52.19 nV/√Hz at 1 MHz.
- **Simulation counts in Report 4.** The executive table lists 39 SPICE runs for Test 7, and the file guide says the scripts run 62 simulations in total.

## Notes

- **Raw simulation data is not in this repository.** The full 2026-12-14 run is about 4 GB
  (3.3 GB of it Monte Carlo); only figures, logs and summary CSVs are kept under `results/`.
- `results/ejecucion.log` is the unedited run log and includes failed runs
  (for example the `p03_frecuencia` corners); `results/reintento_p03.log` is the retry.
- `scripts/barrido_64_codigos.py` has absolute paths hard-coded to the machine it was written on
  (`/home/villa/...`). Edit them before running it elsewhere.
