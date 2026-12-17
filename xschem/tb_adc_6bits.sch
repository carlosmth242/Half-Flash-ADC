v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
E {}
T {Testbench Completo: ADC Two-Step Flash 6-Bit (0.375 V a 1.375 V, fs = 1 MHz)} -520 -300 0 0 0.45 0.45 {}
C {adc_6bits_top.sym} 0 0 0 0 {name=xadc}
C {lab_pin.sym} -20 -180 1 0 {name=p1 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 20 -180 1 0 {name=p2 sig_type=std_logic lab=GND}
C {lab_pin.sym} -120 -120 0 0 {name=p3 sig_type=std_logic lab=Vin}
C {lab_pin.sym} -120 -100 0 0 {name=p4 sig_type=std_logic lab=Vref}
C {lab_pin.sym} -120 -80 0 0 {name=p5 sig_type=std_logic lab=VREFL}
C {lab_pin.sym} -120 -60 0 0 {name=p6 sig_type=std_logic lab=VCM}
C {lab_pin.sym} -120 20 0 0 {name=p7 sig_type=std_logic lab=phi1}
C {lab_pin.sym} -120 40 0 0 {name=p8 sig_type=std_logic lab=phi1_b}
C {lab_pin.sym} -120 60 0 0 {name=p9 sig_type=std_logic lab=phi1e}
C {lab_pin.sym} -120 80 0 0 {name=p10 sig_type=std_logic lab=phi1e_b}
C {lab_pin.sym} -120 100 0 0 {name=p11 sig_type=std_logic lab=phi2}
C {lab_pin.sym} -120 120 0 0 {name=p12 sig_type=std_logic lab=phi2_b}
C {lab_pin.sym} 120 -120 0 1 {name=p13 sig_type=std_logic lab=D5}
C {lab_pin.sym} 120 -100 0 1 {name=p14 sig_type=std_logic lab=D4}
C {lab_pin.sym} 120 -80 0 1 {name=p15 sig_type=std_logic lab=D3}
C {lab_pin.sym} 120 -60 0 1 {name=p16 sig_type=std_logic lab=D2}
C {lab_pin.sym} 120 -40 0 1 {name=p17 sig_type=std_logic lab=D1}
C {lab_pin.sym} 120 -20 0 1 {name=p18 sig_type=std_logic lab=D0}
C {lab_pin.sym} 120 60 0 1 {name=p19 sig_type=std_logic lab=VDAC}
C {lab_pin.sym} 120 80 0 1 {name=p20 sig_type=std_logic lab=Vres}
C {vsource.sym} -560 -120 0 0 {name=V1 value="1.8" savecurrent=false}
C {lab_pin.sym} -560 -150 1 0 {name=p21 sig_type=std_logic lab=VDD}
C {gnd.sym} -560 -90 0 0 {name=l1 lab=GND}
C {vsource.sym} -460 -120 0 0 {name=Vvref value="1.375" savecurrent=false}
C {lab_pin.sym} -460 -150 1 0 {name=p22 sig_type=std_logic lab=Vref}
C {gnd.sym} -460 -90 0 0 {name=l2 lab=GND}
C {vsource.sym} -360 -120 0 0 {name=Vvrefl value="0.375" savecurrent=false}
C {lab_pin.sym} -360 -150 1 0 {name=p23 sig_type=std_logic lab=VREFL}
C {gnd.sym} -360 -90 0 0 {name=l3 lab=GND}
C {vsource.sym} -260 -120 0 0 {name=Vvcm value="0.875" savecurrent=false}
C {lab_pin.sym} -260 -150 1 0 {name=p24 sig_type=std_logic lab=VCM}
C {gnd.sym} -260 -90 0 0 {name=l4 lab=GND}
C {vsource.sym} -560 40 0 0 {name=Vp1 value="PULSE(0 1.8 0 1n 1n 493n 1000n)" savecurrent=false}
C {lab_pin.sym} -560 10 1 0 {name=p25 sig_type=std_logic lab=phi1}
C {gnd.sym} -560 70 0 0 {name=l5 lab=GND}
C {vsource.sym} -460 40 0 0 {name=Vp1b value="PULSE(1.8 0 0 1n 1n 493n 1000n)" savecurrent=false}
C {lab_pin.sym} -460 10 1 0 {name=p26 sig_type=std_logic lab=phi1_b}
C {gnd.sym} -460 70 0 0 {name=l6 lab=GND}
C {vsource.sym} -360 40 0 0 {name=Vp1e value="PULSE(0 1.8 0 1n 1n 488n 1000n)" savecurrent=false}
C {lab_pin.sym} -360 10 1 0 {name=p27 sig_type=std_logic lab=phi1e}
C {gnd.sym} -360 70 0 0 {name=l7 lab=GND}
C {vsource.sym} -260 40 0 0 {name=Vp1eb value="PULSE(1.8 0 0 1n 1n 488n 1000n)" savecurrent=false}
C {lab_pin.sym} -260 10 1 0 {name=p28 sig_type=std_logic lab=phi1e_b}
C {gnd.sym} -260 70 0 0 {name=l8 lab=GND}
C {vsource.sym} -560 190 0 0 {name=Vp2 value="PULSE(0 1.8 500n 1n 1n 493n 1000n)" savecurrent=false}
C {lab_pin.sym} -560 160 1 0 {name=p29 sig_type=std_logic lab=phi2}
C {gnd.sym} -560 220 0 0 {name=l9 lab=GND}
C {vsource.sym} -460 190 0 0 {name=Vp2b value="PULSE(1.8 0 500n 1n 1n 493n 1000n)" savecurrent=false}
C {lab_pin.sym} -460 160 1 0 {name=p30 sig_type=std_logic lab=phi2_b}
C {gnd.sym} -460 220 0 0 {name=l10 lab=GND}
C {vsource.sym} -340 190 0 0 {name=Vin_src value="PWL(0u 0.400 0.99u 0.400 1u 0.550 1.99u 0.550 2u 0.690 2.99u 0.690 3u 0.810 3.99u 0.810 4u 0.900 4.99u 0.900 5u 1.060 5.99u 1.060 6u 1.190 6.99u 1.190 7u 1.330 8.5u 1.330)" savecurrent=false}
C {lab_pin.sym} -340 160 1 0 {name=p31 sig_type=std_logic lab=Vin}
C {gnd.sym} -340 220 0 0 {name=l11 lab=GND}
C {sky130_fd_pr/corner.sym} 320 -140 0 0 {name=CORNER only_toplevel=true corner=tt}
C {code.sym} 320 0 0 0 {name=STDCELLS only_toplevel=true value="tcleval(.include $::SKYWATER_STDCELLS/sky130_fd_sc_hd.spice)"}
C {code_shown.sym} -1080 -260 0 0 {name=s1 only_toplevel=false value="
.temp 27
.control
  set num_threads=4
  save v(vin) v(vdac) v(vres) v(phi1) v(phi2) v(d5) v(d4) v(d3) v(d2) v(d1) v(d0)
  tran 2n 8.5u
  let code6 = (32*v(d5) + 16*v(d4) + 8*v(d3) + 4*v(d2) + 2*v(d1) + v(d0))/1.8
  let v_rec = 0.375 + code6*(1.0/64.0)
  * Medimos la salida sincronizada justo despues de cada flanco phi2_b (1.2u, 2.2u, ..., 8.2u)
  meas tran c1 FIND code6 AT=1.2u
  meas tran c2 FIND code6 AT=2.2u
  meas tran c3 FIND code6 AT=3.2u
  meas tran c4 FIND code6 AT=4.2u
  meas tran c5 FIND code6 AT=5.2u
  meas tran c6 FIND code6 AT=6.2u
  meas tran c7 FIND code6 AT=7.2u
  meas tran c8 FIND code6 AT=8.2u
  print c1 c2 c3 c4 c5 c6 c7 c8
  set wr_singlescale
  set wr_vecnames
  wrdata /tmp/adc6_sim.txt v(vin) v(vdac) v(vres) code6 v_rec
  plot v(vin) v(vdac) v(vres) title 'ADC 6-Bit: Vin, VDAC y Residuo Amplificado Vres'
  plot v(vin) v_rec title 'Entrada Analogica Vin vs. Voltaje Reconstruido 6-Bit'
  plot code6 title 'Codigo Digital de Salida 6-Bit (0 a 63)'
.endc
"}
