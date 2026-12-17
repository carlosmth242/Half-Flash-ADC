v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {ADC Two-Step (Half-Flash) 6-Bit Completo — SKY130 (Rango 0.375 V a 1.375 V, fs = 1 MHz)} -260 -420 0 0 0.5 0.5 {}
T {1. Flash Grueso (3-bit MSB) + Escalera compartida} -120 -260 0 0 0.25 0.25 {}
T {2. DAC 3-bit Voltage Scaling} 320 -260 0 0 0.25 0.25 {}
T {3. Buffer DAC} 720 -260 0 0 0.25 0.25 {}
T {4. Etapa B1: S/H + Restador + Amplificador de Residuo (x8)} -100 150 0 0 0.28 0.28 {}
T {5. Flash Fino (3-bit LSB)} 980 180 0 0 0.25 0.25 {}
T {6. Registro de Salida (6-bit)} 1320 -180 0 0 0.25 0.25 {}
N 80 -10 320 -10 {lab=tap0}
N 80 -30 320 -30 {lab=tap1}
N 80 -50 320 -50 {lab=tap2}
N 80 -70 320 -70 {lab=tap3}
N 80 -90 320 -90 {lab=tap4}
N 80 -110 320 -110 {lab=tap5}
N 80 -130 320 -130 {lab=tap6}
N 80 -150 320 -150 {lab=tap7}
N 320 340 420 340 {lab=X}
N 860 370 980 370 {lab=Vres}
C {flash_adc_core.sym} 0 -80 0 0 {name=xflash_msb}
C {lab_pin.sym} 0 -210 1 0 {name=p1 sig_type=std_logic lab=VDD}
C {lab_pin.sym} -80 -120 0 0 {name=p2 sig_type=std_logic lab=Vin}
C {lab_pin.sym} -80 -40 0 0 {name=p3 sig_type=std_logic lab=Vref}
C {lab_pin.sym} -40 50 3 0 {name=p4 sig_type=std_logic lab=MSB0}
C {lab_pin.sym} 0 50 3 0 {name=p5 sig_type=std_logic lab=MSB1}
C {lab_pin.sym} 40 50 3 0 {name=p6 sig_type=std_logic lab=MSB2}
C {dac_vs3.sym} 400 -80 0 0 {name=xdac}
C {lab_pin.sym} 200 -10 0 0 {name=p7 sig_type=std_logic lab=tap0}
C {lab_pin.sym} 200 -30 0 0 {name=p8 sig_type=std_logic lab=tap1}
C {lab_pin.sym} 200 -50 0 0 {name=p9 sig_type=std_logic lab=tap2}
C {lab_pin.sym} 200 -70 0 0 {name=p10 sig_type=std_logic lab=tap3}
C {lab_pin.sym} 200 -90 0 0 {name=p11 sig_type=std_logic lab=tap4}
C {lab_pin.sym} 200 -110 0 0 {name=p12 sig_type=std_logic lab=tap5}
C {lab_pin.sym} 200 -130 0 0 {name=p13 sig_type=std_logic lab=tap6}
C {lab_pin.sym} 200 -150 0 0 {name=p14 sig_type=std_logic lab=tap7}
C {lab_pin.sym} 360 50 3 0 {name=p15 sig_type=std_logic lab=DAC_B0}
C {lab_pin.sym} 400 50 3 0 {name=p16 sig_type=std_logic lab=DAC_B1}
C {lab_pin.sym} 440 50 3 0 {name=p17 sig_type=std_logic lab=DAC_B2}
C {lab_pin.sym} 400 -210 1 0 {name=p18 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 360 -210 1 0 {name=p19 sig_type=std_logic lab=GND}
C {lab_pin.sym} 480 -80 0 1 {name=p20 sig_type=std_logic lab=sel}
C {opamp_b1.sym} 760 -80 0 0 {name=xbuf_dac}
C {lab_pin.sym} 610 -110 0 0 {name=p21 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 610 -90 0 0 {name=p22 sig_type=std_logic lab=GND}
C {lab_pin.sym} 610 -70 0 0 {name=p23 sig_type=std_logic lab=VDAC}
C {lab_pin.sym} 610 -50 0 0 {name=p24 sig_type=std_logic lab=sel}
C {lab_pin.sym} 910 -110 0 1 {name=p25 sig_type=std_logic lab=VDAC}
C {sample_hold.sym} 100 440 0 0 {name=xsh}
C {lab_pin.sym} -120 340 0 0 {name=p26 sig_type=std_logic lab=Vin}
C {lab_pin.sym} -120 420 0 0 {name=p27 sig_type=std_logic lab=VDAC}
C {lab_pin.sym} 60 270 1 0 {name=p28 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 140 270 1 0 {name=p29 sig_type=std_logic lab=GND}
C {lab_pin.sym} -50 610 3 0 {name=p30 sig_type=std_logic lab=phi1}
C {lab_pin.sym} -20 610 3 0 {name=p31 sig_type=std_logic lab=phi1_b}
C {lab_pin.sym} 40 610 3 0 {name=p32 sig_type=std_logic lab=phi2}
C {lab_pin.sym} 70 610 3 0 {name=p33 sig_type=std_logic lab=phi2_b}
C {lab_pin.sym} 160 610 3 0 {name=p34 sig_type=std_logic lab=VCM}
C {lab_pin.sym} 220 610 3 0 {name=p35 sig_type=std_logic lab=phi1e}
C {lab_pin.sym} 250 610 3 0 {name=p36 sig_type=std_logic lab=phi1e_b}
C {amp_residuo.sym} 640 330 0 0 {name=xamp}
C {lab_pin.sym} 370 340 1 0 {name=p37 sig_type=std_logic lab=X}
C {lab_pin.sym} 420 400 0 0 {name=p38 sig_type=std_logic lab=VCM}
C {lab_pin.sym} 860 370 0 1 {name=p39 sig_type=std_logic lab=Vres}
C {lab_pin.sym} 490 160 1 0 {name=p40 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 520 160 1 0 {name=p41 sig_type=std_logic lab=GND}
C {lab_pin.sym} 680 160 1 0 {name=p42 sig_type=std_logic lab=VREFL}
C {lab_pin.sym} 580 500 3 0 {name=p43 sig_type=std_logic lab=phi1}
C {lab_pin.sym} 610 500 3 0 {name=p44 sig_type=std_logic lab=phi1_b}
C {lab_pin.sym} 670 500 3 0 {name=p45 sig_type=std_logic lab=phi2}
C {lab_pin.sym} 700 500 3 0 {name=p46 sig_type=std_logic lab=phi2_b}
C {flash_fino.sym} 1060 410 0 0 {name=xflash_lsb}
C {lab_pin.sym} 1060 300 1 0 {name=p47 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 980 450 0 0 {name=p48 sig_type=std_logic lab=Vref}
C {lab_pin.sym} 1020 520 3 0 {name=p49 sig_type=std_logic lab=LSB0}
C {lab_pin.sym} 1060 520 3 0 {name=p50 sig_type=std_logic lab=LSB1}
C {lab_pin.sym} 1100 520 3 0 {name=p51 sig_type=std_logic lab=LSB2}
C {reg_salida_6b.sym} 1420 20 0 0 {name=xreg}
C {lab_pin.sym} 1400 -130 1 0 {name=p52 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 1440 -130 1 0 {name=p53 sig_type=std_logic lab=GND}
C {lab_pin.sym} 1380 170 3 0 {name=p54 sig_type=std_logic lab=phi1_b}
C {lab_pin.sym} 1460 170 3 0 {name=p55 sig_type=std_logic lab=phi2_b}
C {lab_pin.sym} 1320 -80 0 0 {name=p56 sig_type=std_logic lab=MSB2}
C {lab_pin.sym} 1320 -60 0 0 {name=p57 sig_type=std_logic lab=MSB1}
C {lab_pin.sym} 1320 -40 0 0 {name=p58 sig_type=std_logic lab=MSB0}
C {lab_pin.sym} 1320 40 0 0 {name=p59 sig_type=std_logic lab=LSB2}
C {lab_pin.sym} 1320 60 0 0 {name=p60 sig_type=std_logic lab=LSB1}
C {lab_pin.sym} 1320 80 0 0 {name=p61 sig_type=std_logic lab=LSB0}
C {lab_pin.sym} 1520 -90 0 1 {name=p62 sig_type=std_logic lab=DAC_B2}
C {lab_pin.sym} 1520 -70 0 1 {name=p63 sig_type=std_logic lab=DAC_B1}
C {lab_pin.sym} 1520 -50 0 1 {name=p64 sig_type=std_logic lab=DAC_B0}
C {lab_pin.sym} 1520 0 0 1 {name=p65 sig_type=std_logic lab=D5}
C {lab_pin.sym} 1520 20 0 1 {name=p66 sig_type=std_logic lab=D4}
C {lab_pin.sym} 1520 40 0 1 {name=p67 sig_type=std_logic lab=D3}
C {lab_pin.sym} 1520 60 0 1 {name=p68 sig_type=std_logic lab=D2}
C {lab_pin.sym} 1520 80 0 1 {name=p69 sig_type=std_logic lab=D1}
C {lab_pin.sym} 1520 100 0 1 {name=p70 sig_type=std_logic lab=D0}
C {iopin.sym} -460 -240 0 0 {name=q1 lab=VDD}
C {iopin.sym} -460 -200 0 0 {name=q2 lab=GND}
C {ipin.sym} -460 -160 0 0 {name=q3 lab=Vin}
C {ipin.sym} -460 -120 0 0 {name=q4 lab=Vref}
C {ipin.sym} -460 -80 0 0 {name=q5 lab=VREFL}
C {ipin.sym} -460 -40 0 0 {name=q6 lab=VCM}
C {ipin.sym} -460 0 0 0 {name=q7 lab=phi1}
C {ipin.sym} -460 40 0 0 {name=q8 lab=phi1_b}
C {ipin.sym} -460 80 0 0 {name=q9 lab=phi1e}
C {ipin.sym} -460 120 0 0 {name=q10 lab=phi1e_b}
C {ipin.sym} -460 160 0 0 {name=q11 lab=phi2}
C {ipin.sym} -460 200 0 0 {name=q12 lab=phi2_b}
C {opin.sym} -460 260 0 0 {name=q13 lab=D5}
C {opin.sym} -460 300 0 0 {name=q14 lab=D4}
C {opin.sym} -460 340 0 0 {name=q15 lab=D3}
C {opin.sym} -460 380 0 0 {name=q16 lab=D2}
C {opin.sym} -460 420 0 0 {name=q17 lab=D1}
C {opin.sym} -460 460 0 0 {name=q18 lab=D0}
C {opin.sym} -460 520 0 0 {name=q19 lab=VDAC}
C {opin.sym} -460 560 0 0 {name=q20 lab=Vres}
