v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
E {}
T {Testbench: flash_fino (LSB 3-bit, rango 0.375 V a 1.375 V, sin pines tapN)} -420 -220 0 0 0.45 0.45 {}
C {flash_fino.sym} 0 0 0 0 {name=x1}
C {lab_pin.sym} 0 -110 1 0 {name=p1 sig_type=std_logic lab=VDD}
C {lab_pin.sym} -80 -40 0 0 {name=p2 sig_type=std_logic lab=Vin}
C {lab_pin.sym} -80 40 0 0 {name=p3 sig_type=std_logic lab=Vref}
C {lab_pin.sym} -40 110 3 0 {name=p4 sig_type=std_logic lab=B0}
C {lab_pin.sym} 0 110 3 0 {name=p5 sig_type=std_logic lab=B1}
C {lab_pin.sym} 40 110 3 0 {name=p6 sig_type=std_logic lab=B2}
C {vsource.sym} -420 120 0 0 {name=V1 value=1.8 savecurrent=false}
C {lab_pin.sym} -420 90 1 0 {name=p7 sig_type=std_logic lab=VDD}
C {gnd.sym} -420 150 0 0 {name=l1 lab=GND}
C {vsource.sym} -300 120 0 0 {name=V2 value=1.375 savecurrent=false}
C {lab_pin.sym} -300 90 1 0 {name=p8 sig_type=std_logic lab=Vref}
C {gnd.sym} -300 150 0 0 {name=l2 lab=GND}
C {vsource.sym} -180 120 0 0 {name=V3 value="PWL(0 0.30 160u 1.45)" savecurrent=false}
C {lab_pin.sym} -180 90 1 0 {name=p9 sig_type=std_logic lab=Vin}
C {gnd.sym} -180 150 0 0 {name=l3 lab=GND}
C {sky130_fd_pr/corner.sym} 240 -120 0 0 {name=CORNER only_toplevel=true corner=tt}
C {code.sym} 240 20 0 0 {name=STDCELLS only_toplevel=true value="tcleval(.include $::SKYWATER_STDCELLS/sky130_fd_sc_hd.spice)"}
C {code_shown.sym} -900 -180 0 0 {name=s1 only_toplevel=false value="
.temp 27
.control
  save v(vin) v(b0) v(b1) v(b2)
  tran 200n 160u
  let codigo = (4*v(b2) + 2*v(b1) + v(b0))/1.8
  meas tran c0 FIND codigo AT=10u
  meas tran c1 FIND codigo AT=30u
  meas tran c2 FIND codigo AT=48u
  meas tran c3 FIND codigo AT=65u
  meas tran c4 FIND codigo AT=82u
  meas tran c5 FIND codigo AT=100u
  meas tran c6 FIND codigo AT=118u
  meas tran c7 FIND codigo AT=140u
  print c0 c1 c2 c3 c4 c5 c6 c7
  plot v(vin) codigo/5 title 'flash_fino: Entrada Vin (0.30 a 1.45 V) y Codigo 3-bit / 5'
  plot v(b0) v(b1)+2 v(b2)+4 title 'flash_fino: Bits B0, B1, B2'
.endc
"}
