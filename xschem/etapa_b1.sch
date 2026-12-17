v {xschem version=3.4.4 file_version=1.2
}
G {}
K {}
V {}
S {}
E {}
T {Etapa B1 del ADC half-flash: S/H + restador y amplificador de residuo (Vres = VREFL + 8·(Vin − VDAC))} -260 -470 0 0 0.45 0.45 {}
C {sample_hold.sym} 0 0 0 0 {name=xsh}
C {amp_residuo.sym} 640 -110 0 0 {name=xamp}
C {lab_pin.sym} -220 -100 0 0 {name=l1 sig_type=std_logic lab=Vin}
C {lab_pin.sym} -220 -20 0 0 {name=l2 sig_type=std_logic lab=VDAC}
C {lab_pin.sym} -40 -170 1 0 {name=l3 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 40 -170 1 0 {name=l4 sig_type=std_logic lab=GND}
C {lab_pin.sym} -150 170 3 0 {name=l5 sig_type=std_logic lab=phi1}
C {lab_pin.sym} -120 170 3 0 {name=l6 sig_type=std_logic lab=phi1_b}
C {lab_pin.sym} -60 170 3 0 {name=l7 sig_type=std_logic lab=phi2}
C {lab_pin.sym} -30 170 3 0 {name=l8 sig_type=std_logic lab=phi2_b}
C {lab_pin.sym} 60 170 3 0 {name=l9 sig_type=std_logic lab=VCM}
C {lab_pin.sym} 120 170 3 0 {name=l10 sig_type=std_logic lab=phi1e}
C {lab_pin.sym} 150 170 3 0 {name=l11 sig_type=std_logic lab=phi1e_b}
C {lab_pin.sym} 420 -40 0 0 {name=l12 sig_type=std_logic lab=VCM}
C {lab_pin.sym} 860 -70 0 1 {name=l13 sig_type=std_logic lab=Vres}
C {lab_pin.sym} 490 -280 1 0 {name=l14 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 520 -280 1 0 {name=l15 sig_type=std_logic lab=GND}
C {lab_pin.sym} 680 -280 1 0 {name=l16 sig_type=std_logic lab=VREFL}
C {lab_pin.sym} 580 60 3 0 {name=l17 sig_type=std_logic lab=phi1}
C {lab_pin.sym} 610 60 3 0 {name=l18 sig_type=std_logic lab=phi1_b}
C {lab_pin.sym} 670 60 3 0 {name=l19 sig_type=std_logic lab=phi2}
C {lab_pin.sym} 700 60 3 0 {name=l20 sig_type=std_logic lab=phi2_b}
N 220 -100 420 -100 {lab=X}
C {lab_pin.sym} 320 -100 1 0 {name=l21 sig_type=std_logic lab=X}
