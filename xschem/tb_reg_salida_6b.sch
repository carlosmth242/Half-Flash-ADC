v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
E {}
T {Testbench: reg_salida_6b (Registro MSB en phi1_b + Registro 6-bit Sincronizado en phi2_b)} -460 -280 0 0 0.42 0.42 {}
C {reg_salida_6b.sym} 0 0 0 0 {name=x1}
C {lab_pin.sym} -20 -150 1 0 {name=p1 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 20 -150 1 0 {name=p2 sig_type=std_logic lab=GND}
C {lab_pin.sym} -40 150 3 0 {name=p3 sig_type=std_logic lab=phi1_b}
C {lab_pin.sym} 40 150 3 0 {name=p4 sig_type=std_logic lab=phi2_b}
C {lab_pin.sym} -100 -100 0 0 {name=p5 sig_type=std_logic lab=MSB2}
C {lab_pin.sym} -100 -80 0 0 {name=p6 sig_type=std_logic lab=MSB1}
C {lab_pin.sym} -100 -60 0 0 {name=p7 sig_type=std_logic lab=MSB0}
C {lab_pin.sym} -100 20 0 0 {name=p8 sig_type=std_logic lab=LSB2}
C {lab_pin.sym} -100 40 0 0 {name=p9 sig_type=std_logic lab=LSB1}
C {lab_pin.sym} -100 60 0 0 {name=p10 sig_type=std_logic lab=LSB0}
C {lab_pin.sym} 100 -110 0 1 {name=p11 sig_type=std_logic lab=DAC_B2}
C {lab_pin.sym} 100 -90 0 1 {name=p12 sig_type=std_logic lab=DAC_B1}
C {lab_pin.sym} 100 -70 0 1 {name=p13 sig_type=std_logic lab=DAC_B0}
C {lab_pin.sym} 100 -20 0 1 {name=p14 sig_type=std_logic lab=D5}
C {lab_pin.sym} 100 0 0 1 {name=p15 sig_type=std_logic lab=D4}
C {lab_pin.sym} 100 20 0 1 {name=p16 sig_type=std_logic lab=D3}
C {lab_pin.sym} 100 40 0 1 {name=p17 sig_type=std_logic lab=D2}
C {lab_pin.sym} 100 60 0 1 {name=p18 sig_type=std_logic lab=D1}
C {lab_pin.sym} 100 80 0 1 {name=p19 sig_type=std_logic lab=D0}
C {vsource.sym} -520 60 0 0 {name=V1 value=1.8 savecurrent=false}
C {lab_pin.sym} -520 30 1 0 {name=p20 sig_type=std_logic lab=VDD}
C {gnd.sym} -520 90 0 0 {name=l1 lab=GND}
C {vsource.sym} -420 60 0 0 {name=Vp1b value="PULSE(1.8 0 0 1n 1n 493n 1000n)" savecurrent=false}
C {lab_pin.sym} -420 30 1 0 {name=p21 sig_type=std_logic lab=phi1_b}
C {gnd.sym} -420 90 0 0 {name=l2 lab=GND}
C {vsource.sym} -320 60 0 0 {name=Vp2b value="PULSE(1.8 0 500n 1n 1n 493n 1000n)" savecurrent=false}
C {lab_pin.sym} -320 30 1 0 {name=p22 sig_type=std_logic lab=phi2_b}
C {gnd.sym} -320 90 0 0 {name=l3 lab=GND}
C {vsource.sym} -520 200 0 0 {name=Vm2 value="PWL(0 1.8 600n 1.8 605n 0 1000n 0 1600n 0 1605n 1.8 2000n 1.8)" savecurrent=false}
C {lab_pin.sym} -520 170 1 0 {name=p23 sig_type=std_logic lab=MSB2}
C {gnd.sym} -520 230 0 0 {name=l4 lab=GND}
C {vsource.sym} -420 200 0 0 {name=Vm1 value="PWL(0 0 1000n 0 1005n 1.8 2000n 1.8 2005n 1.8)" savecurrent=false}
C {lab_pin.sym} -420 170 1 0 {name=p24 sig_type=std_logic lab=MSB1}
C {gnd.sym} -420 230 0 0 {name=l5 lab=GND}
C {vsource.sym} -320 200 0 0 {name=Vm0 value="PWL(0 1.8 1000n 1.8 1005n 0 2000n 0 2005n 1.8)" savecurrent=false}
C {lab_pin.sym} -320 170 1 0 {name=p25 sig_type=std_logic lab=MSB0}
C {gnd.sym} -320 230 0 0 {name=l6 lab=GND}
C {vsource.sym} -520 340 0 0 {name=Vl2 value="PWL(0 0 700n 0 705n 1.8 1700n 1.8 1705n 0 2700n 0 2705n 1.8)" savecurrent=false}
C {lab_pin.sym} -520 310 1 0 {name=p26 sig_type=std_logic lab=LSB2}
C {gnd.sym} -520 370 0 0 {name=l7 lab=GND}
C {vsource.sym} -420 340 0 0 {name=Vl1 value="PWL(0 0 700n 0 705n 0 1700n 0 1705n 1.8 2700n 1.8 2705n 1.8)" savecurrent=false}
C {lab_pin.sym} -420 310 1 0 {name=p27 sig_type=std_logic lab=LSB1}
C {gnd.sym} -420 370 0 0 {name=l8 lab=GND}
C {vsource.sym} -320 340 0 0 {name=Vl0 value="PWL(0 0 700n 0 705n 1.8 1700n 1.8 1705n 0 2700n 0 2705n 0)" savecurrent=false}
C {lab_pin.sym} -320 310 1 0 {name=p28 sig_type=std_logic lab=LSB0}
C {gnd.sym} -320 370 0 0 {name=l9 lab=GND}
C {sky130_fd_pr/corner.sym} 280 -140 0 0 {name=CORNER only_toplevel=true corner=tt}
C {code.sym} 280 0 0 0 {name=STDCELLS only_toplevel=true value="tcleval(.include $::SKYWATER_STDCELLS/sky130_fd_sc_hd.spice)"}
C {code_shown.sym} -1020 -240 0 0 {name=s1 only_toplevel=false value="
.temp 27
.control
  save v(phi1_b) v(phi2_b) v(msb2) v(msb1) v(msb0) v(lsb2) v(lsb1) v(lsb0) v(dac_b2) v(dac_b1) v(dac_b0) v(d5) v(d4) v(d3) v(d2) v(d1) v(d0)
  tran 2n 3.5u
  let dac_code = (4*v(dac_b2) + 2*v(dac_b1) + v(dac_b0))/1.8
  let out_code = (32*v(d5) + 16*v(d4) + 8*v(d3) + 4*v(d2) + 2*v(d1) + v(d0))/1.8
  * Ciclo 1: MSB=101 (5) en phi1, LSB=101 (5) en phi2 -> Esperado DAC=5 en t=800n, OUT=45 (101101) en t=1200n
  * Ciclo 2: MSB=010 (2) en phi1, LSB=010 (2) en phi2 -> Esperado DAC=2 en t=1800n, OUT=18 (010010) en t=2200n
  * Ciclo 3: MSB=111 (7) en phi1, LSB=110 (6) en phi2 -> Esperado DAC=7 en t=2800n, OUT=62 (111110) en t=3200n
  meas tran dac_c1 FIND dac_code AT=800n
  meas tran out_c1 FIND out_code AT=1200n
  meas tran dac_c2 FIND dac_code AT=1800n
  meas tran out_c2 FIND out_code AT=2200n
  meas tran dac_c3 FIND dac_code AT=2800n
  meas tran out_c3 FIND out_code AT=3200n
  print dac_c1 out_c1 dac_c2 out_c2 dac_c3 out_c3
  plot v(phi1_b) v(phi2_b)+2.5 dac_code+5 title 'Relojes phi1_b, phi2_b y Codigo Retenido DAC_B[2:0]'
  plot v(d0) v(d1)+2 v(d2)+4 v(d3)+6 v(d4)+8 v(d5)+10 title 'Salida Sincronizada 6-Bit D5..D0'
.endc
"}
