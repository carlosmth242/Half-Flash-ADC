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
T {Testbench etapa B1: fuentes ideales, 8 conversiones, una por cada Vin} -1300 -470 0 0 0.45 0.45 {}
C {vsource.sym} -1300 -200 0 0 {name=V1 value="1.8" savecurrent=false}
C {lab_pin.sym} -1300 -230 1 0 {name=l501 sig_type=std_logic lab=VDD}
C {lab_pin.sym} -1300 -170 3 0 {name=l502 sig_type=std_logic lab=GND}
C {vsource.sym} -1190 -200 0 0 {name=Vvcm value="0.875" savecurrent=false}
C {lab_pin.sym} -1190 -230 1 0 {name=l503 sig_type=std_logic lab=VCM}
C {lab_pin.sym} -1190 -170 3 0 {name=l504 sig_type=std_logic lab=GND}
C {vsource.sym} -1080 -200 0 0 {name=Vvrefl value="0.375" savecurrent=false}
C {lab_pin.sym} -1080 -230 1 0 {name=l505 sig_type=std_logic lab=VREFL}
C {lab_pin.sym} -1080 -170 3 0 {name=l506 sig_type=std_logic lab=GND}
C {vsource.sym} -970 -200 0 0 {name=Vp1 value="PULSE(0 1.8 0 1n 1n 493n 1000n)" savecurrent=false}
C {lab_pin.sym} -970 -230 1 0 {name=l507 sig_type=std_logic lab=phi1}
C {lab_pin.sym} -970 -170 3 0 {name=l508 sig_type=std_logic lab=GND}
C {vsource.sym} -860 -200 0 0 {name=Vp1b value="PULSE(1.8 0 0 1n 1n 493n 1000n)" savecurrent=false}
C {lab_pin.sym} -860 -230 1 0 {name=l509 sig_type=std_logic lab=phi1_b}
C {lab_pin.sym} -860 -170 3 0 {name=l510 sig_type=std_logic lab=GND}
C {vsource.sym} -750 -200 0 0 {name=Vp1e value="PULSE(0 1.8 0 1n 1n 488n 1000n)" savecurrent=false}
C {lab_pin.sym} -750 -230 1 0 {name=l511 sig_type=std_logic lab=phi1e}
C {lab_pin.sym} -750 -170 3 0 {name=l512 sig_type=std_logic lab=GND}
C {vsource.sym} -1300 20 0 0 {name=Vp1eb value="PULSE(1.8 0 0 1n 1n 488n 1000n)" savecurrent=false}
C {lab_pin.sym} -1300 -10 1 0 {name=l513 sig_type=std_logic lab=phi1e_b}
C {lab_pin.sym} -1300 50 3 0 {name=l514 sig_type=std_logic lab=GND}
C {vsource.sym} -1190 20 0 0 {name=Vp2 value="PULSE(0 1.8 500n 1n 1n 493n 1000n)" savecurrent=false}
C {lab_pin.sym} -1190 -10 1 0 {name=l515 sig_type=std_logic lab=phi2}
C {lab_pin.sym} -1190 50 3 0 {name=l516 sig_type=std_logic lab=GND}
C {vsource.sym} -1080 20 0 0 {name=Vp2b value="PULSE(1.8 0 500n 1n 1n 493n 1000n)" savecurrent=false}
C {lab_pin.sym} -1080 -10 1 0 {name=l517 sig_type=std_logic lab=phi2_b}
C {lab_pin.sym} -1080 50 3 0 {name=l518 sig_type=std_logic lab=GND}
C {vsource.sym} -970 20 0 0 {name=Vdac value="PWL(0u 0.375 0.5u 0.375 0.51u 0.375 1u 0.375 1.5u 0.375 1.51u 0.5 2u 0.5 2.5u 0.5 2.51u 0.625 3u 0.625 3.5u 0.625 3.51u 0.75 4u 0.75 4.5u 0.75 4.51u 0.875 5u 0.875 5.5u 0.875 5.51u 1.0 6u 1.0 6.5u 1.0 6.51u 1.125 7u 1.125 7.5u 1.125 7.51u 1.25)" savecurrent=false}
C {lab_pin.sym} -970 -10 1 0 {name=l519 sig_type=std_logic lab=VDAC}
C {lab_pin.sym} -970 50 3 0 {name=l520 sig_type=std_logic lab=GND}
C {vsource.sym} -860 20 0 0 {name=Vsig value="PWL(0u 0.4 0.999u 0.4 1u 0.55 1.999u 0.55 2u 0.69 2.999u 0.69 3u 0.81 3.999u 0.81 4u 0.9 4.999u 0.9 5u 1.06 5.999u 1.06 6u 1.19 6.999u 1.19 7u 1.33 7.999u 1.33)" savecurrent=false}
C {lab_pin.sym} -860 -10 1 0 {name=l521 sig_type=std_logic lab=vsig}
C {lab_pin.sym} -860 50 3 0 {name=l522 sig_type=std_logic lab=GND}
C {res.sym} -500 300 0 0 {name=Rpin value=500 footprint=1206 device=resistor m=1}
C {lab_pin.sym} -500 270 1 0 {name=l523 sig_type=std_logic lab=vsig}
C {lab_pin.sym} -500 330 3 0 {name=l524 sig_type=std_logic lab=Vin}
C {capa.sym} -400 300 0 0 {name=Cpin m=1 value=5p footprint=1206 device="ceramic capacitor"}
C {lab_pin.sym} -400 270 1 0 {name=l525 sig_type=std_logic lab=Vin}
C {lab_pin.sym} -400 330 3 0 {name=l526 sig_type=std_logic lab=GND}
C {gnd.sym} -1300 500 0 0 {name=l499 lab=GND}
C {lab_pin.sym} -1300 500 0 0 {name=l527 sig_type=std_logic lab=GND}
C {sky130_fd_pr/corner.sym} -1300 650 0 0 {name=CORNER only_toplevel=false corner=tt}
C {code_shown.sym} -900 600 0 0 {name=s1 only_toplevel=false value="
.temp 27
.control
  set num_threads=4
  save all
  tran 0.5n 8u
  wrdata vres.txt v(Vres) v(Vin) v(VDAC) v(X)
.endc
"}
