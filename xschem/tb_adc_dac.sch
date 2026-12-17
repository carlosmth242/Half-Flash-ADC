v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
E {}
C {flash_adc_core.sym} 0 0 0 0 {name=x1}
C {lab_pin.sym} -80 -40 0 0 {name=p1 sig_type=std_logic lab=Vin}
C {lab_pin.sym} -80 40 0 0 {name=p2 sig_type=std_logic lab=Vref}
C {lab_pin.sym} 0 -130 1 0 {name=p3 sig_type=std_logic lab=VDD}
C {lab_pin.sym} -40 130 3 0 {name=p4 sig_type=std_logic lab=B0}
C {lab_pin.sym} 0 130 3 0 {name=p5 sig_type=std_logic lab=B1}
C {lab_pin.sym} 40 130 3 0 {name=p6 sig_type=std_logic lab=B2}
C {dac_vs3.sym} 400 0 0 0 {name=x2}
N 80 70 320 70 {lab=tap0}
C {lab_pin.sym} 200 70 0 0 {name=p7 sig_type=std_logic lab=tap0}
N 80 50 320 50 {lab=tap1}
C {lab_pin.sym} 200 50 0 0 {name=p8 sig_type=std_logic lab=tap1}
N 80 30 320 30 {lab=tap2}
C {lab_pin.sym} 200 30 0 0 {name=p9 sig_type=std_logic lab=tap2}
N 80 10 320 10 {lab=tap3}
C {lab_pin.sym} 200 10 0 0 {name=p10 sig_type=std_logic lab=tap3}
N 80 -10 320 -10 {lab=tap4}
C {lab_pin.sym} 200 -10 0 0 {name=p11 sig_type=std_logic lab=tap4}
N 80 -30 320 -30 {lab=tap5}
C {lab_pin.sym} 200 -30 0 0 {name=p12 sig_type=std_logic lab=tap5}
N 80 -50 320 -50 {lab=tap6}
C {lab_pin.sym} 200 -50 0 0 {name=p13 sig_type=std_logic lab=tap6}
N 80 -70 320 -70 {lab=tap7}
C {lab_pin.sym} 200 -70 0 0 {name=p14 sig_type=std_logic lab=tap7}
C {lab_pin.sym} 360 130 3 0 {name=p15 sig_type=std_logic lab=B0}
C {lab_pin.sym} 400 130 3 0 {name=p16 sig_type=std_logic lab=B1}
C {lab_pin.sym} 440 130 3 0 {name=p17 sig_type=std_logic lab=B2}
C {lab_pin.sym} 400 -130 1 0 {name=p18 sig_type=std_logic lab=VDD}
N 360 -160 360 -130 {lab=GND}
C {lab_pin.sym} 360 -160 1 0 {name=p19 sig_type=std_logic lab=GND}
C {lab_pin.sym} 480 0 0 1 {name=p20 sig_type=std_logic lab=sel}
C {opamp.sym} 760 0 0 0 {name=x3}
C {lab_pin.sym} 610 -30 0 0 {name=p21 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 610 -10 0 0 {name=p22 sig_type=std_logic lab=GND}
C {lab_pin.sym} 910 -30 0 1 {name=p23 sig_type=std_logic lab=Vout}
C {lab_pin.sym} 610 10 0 0 {name=p24 sig_type=std_logic lab=Vout}
C {lab_pin.sym} 610 30 0 0 {name=p25 sig_type=std_logic lab=sel}
C {capa.sym} 1020 40 0 0 {name=CL m=1 value=1p}
C {lab_pin.sym} 1020 10 1 0 {name=p26 sig_type=std_logic lab=Vout}
C {gnd.sym} 1020 70 0 0 {name=l27 lab=GND}
C {vsource.sym} -560 260 0 0 {name=V1 value=1.8 savecurrent=false}
C {lab_pin.sym} -560 230 1 0 {name=p28 sig_type=std_logic lab=VDD}
C {gnd.sym} -560 290 0 0 {name=l29 lab=GND}
C {vsource.sym} -420 260 0 0 {name=V2 value=1.375 savecurrent=false}
C {lab_pin.sym} -420 230 1 0 {name=p30 sig_type=std_logic lab=Vref}
C {gnd.sym} -420 290 0 0 {name=l31 lab=GND}
C {vsource.sym} -280 260 0 0 {name=V3 value="PWL(0 0 200u 1.5)" savecurrent=false}
C {lab_pin.sym} -280 230 1 0 {name=p32 sig_type=std_logic lab=Vin}
C {gnd.sym} -280 290 0 0 {name=l33 lab=GND}
C {sky130_fd_pr/corner.sym} -100 240 0 0 {name=CORNER only_toplevel=true corner=tt}
T {Testbench: flash ADC 3 bits -> DAC voltage scaling} -580 -240 0 0 0.6 0.6 {}
C {code_shown.sym} -1300 -240 0 0 {name=s1 only_toplevel=false value="
.control
  save all
  tran 100n 200u
  let codigo = (4*v(b2) + 2*v(b1) + v(b0))/1.8
  * se mide en el centro de cada intervalo del ADC
  meas tran vdac0 find v(vout) at=58.333u
  meas tran cod0 find codigo at=58.333u
  meas tran vdac1 find v(vout) at=75.000u
  meas tran cod1 find codigo at=75.000u
  meas tran vdac2 find v(vout) at=91.667u
  meas tran cod2 find codigo at=91.667u
  meas tran vdac3 find v(vout) at=108.333u
  meas tran cod3 find codigo at=108.333u
  meas tran vdac4 find v(vout) at=125.000u
  meas tran cod4 find codigo at=125.000u
  meas tran vdac5 find v(vout) at=141.667u
  meas tran cod5 find codigo at=141.667u
  meas tran vdac6 find v(vout) at=158.333u
  meas tran cod6 find codigo at=158.333u
  meas tran vdac7 find v(vout) at=175.000u
  meas tran cod7 find codigo at=175.000u
  let err0_mV = (vdac0 - 0.375)*1000
  let err1_mV = (vdac1 - 0.5)*1000
  let err2_mV = (vdac2 - 0.625)*1000
  let err3_mV = (vdac3 - 0.75)*1000
  let err4_mV = (vdac4 - 0.875)*1000
  let err5_mV = (vdac5 - 1.0)*1000
  let err6_mV = (vdac6 - 1.125)*1000
  let err7_mV = (vdac7 - 1.25)*1000
  print err0_mV err1_mV err2_mV err3_mV err4_mV err5_mV err6_mV err7_mV
  write tb_adc_dac.raw
  plot v(vin) v(vout) title 'Entrada del ADC y salida del DAC'
  plot v(b0) v(b1)+2 v(b2)+4 title 'Bits B0, B1, B2'
.endc
"}
C {code.sym} 20 240 0 0 {name=STDCELLS only_toplevel=true value="tcleval(.include $::SKYWATER_STDCELLS/sky130_fd_sc_hd.spice)"}
