v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
E {}
T {Registro de Salida 6-Bit (Two-Step Flash ADC)} -260 -340 0 0 0.45 0.45 {}
T {Etapa 1: Retencion MSB (flanco subida phi1_b -> sostiene DAC_B2..0 en phi2)} -260 -280 0 0 0.28 0.28 {}
T {Etapa 2: Registro Final Sincronizado (flanco subida phi2_b -> D5..D0)} 180 -280 0 0 0.28 0.28 {}
C {sky130_stdcells/dfxtp_1.sym} -100 -200 0 0 {name=xff_msb2 VGND=GND VNB=GND VPB=VDD VPWR=VDD prefix=sky130_fd_sc_hd__ }
C {lab_pin.sym} -190 -210 0 0 {name=l1 sig_type=std_logic lab=phi1_b}
C {lab_pin.sym} -190 -190 0 0 {name=l2 sig_type=std_logic lab=MSB2}
C {lab_pin.sym} -10 -210 0 1 {name=l3 sig_type=std_logic lab=DAC_B2}
C {sky130_stdcells/dfxtp_1.sym} -100 -100 0 0 {name=xff_msb1 VGND=GND VNB=GND VPB=VDD VPWR=VDD prefix=sky130_fd_sc_hd__ }
C {lab_pin.sym} -190 -110 0 0 {name=l4 sig_type=std_logic lab=phi1_b}
C {lab_pin.sym} -190 -90 0 0 {name=l5 sig_type=std_logic lab=MSB1}
C {lab_pin.sym} -10 -110 0 1 {name=l6 sig_type=std_logic lab=DAC_B1}
C {sky130_stdcells/dfxtp_1.sym} -100 0 0 0 {name=xff_msb0 VGND=GND VNB=GND VPB=VDD VPWR=VDD prefix=sky130_fd_sc_hd__ }
C {lab_pin.sym} -190 -10 0 0 {name=l7 sig_type=std_logic lab=phi1_b}
C {lab_pin.sym} -190 10 0 0 {name=l8 sig_type=std_logic lab=MSB0}
C {lab_pin.sym} -10 -10 0 1 {name=l9 sig_type=std_logic lab=DAC_B0}
C {sky130_stdcells/dfxtp_1.sym} 320 -200 0 0 {name=xff_d5 VGND=GND VNB=GND VPB=VDD VPWR=VDD prefix=sky130_fd_sc_hd__ }
C {lab_pin.sym} 230 -210 0 0 {name=l10 sig_type=std_logic lab=phi2_b}
C {lab_pin.sym} 230 -190 0 0 {name=l11 sig_type=std_logic lab=DAC_B2}
C {lab_pin.sym} 410 -210 0 1 {name=l12 sig_type=std_logic lab=D5}
C {sky130_stdcells/dfxtp_1.sym} 320 -100 0 0 {name=xff_d4 VGND=GND VNB=GND VPB=VDD VPWR=VDD prefix=sky130_fd_sc_hd__ }
C {lab_pin.sym} 230 -110 0 0 {name=l13 sig_type=std_logic lab=phi2_b}
C {lab_pin.sym} 230 -90 0 0 {name=l14 sig_type=std_logic lab=DAC_B1}
C {lab_pin.sym} 410 -110 0 1 {name=l15 sig_type=std_logic lab=D4}
C {sky130_stdcells/dfxtp_1.sym} 320 0 0 0 {name=xff_d3 VGND=GND VNB=GND VPB=VDD VPWR=VDD prefix=sky130_fd_sc_hd__ }
C {lab_pin.sym} 230 -10 0 0 {name=l16 sig_type=std_logic lab=phi2_b}
C {lab_pin.sym} 230 10 0 0 {name=l17 sig_type=std_logic lab=DAC_B0}
C {lab_pin.sym} 410 -10 0 1 {name=l18 sig_type=std_logic lab=D3}
C {sky130_stdcells/dfxtp_1.sym} 320 120 0 0 {name=xff_d2 VGND=GND VNB=GND VPB=VDD VPWR=VDD prefix=sky130_fd_sc_hd__ }
C {lab_pin.sym} 230 110 0 0 {name=l19 sig_type=std_logic lab=phi2_b}
C {lab_pin.sym} 230 130 0 0 {name=l20 sig_type=std_logic lab=LSB2}
C {lab_pin.sym} 410 110 0 1 {name=l21 sig_type=std_logic lab=D2}
C {sky130_stdcells/dfxtp_1.sym} 320 220 0 0 {name=xff_d1 VGND=GND VNB=GND VPB=VDD VPWR=VDD prefix=sky130_fd_sc_hd__ }
C {lab_pin.sym} 230 210 0 0 {name=l22 sig_type=std_logic lab=phi2_b}
C {lab_pin.sym} 230 230 0 0 {name=l23 sig_type=std_logic lab=LSB1}
C {lab_pin.sym} 410 210 0 1 {name=l24 sig_type=std_logic lab=D1}
C {sky130_stdcells/dfxtp_1.sym} 320 320 0 0 {name=xff_d0 VGND=GND VNB=GND VPB=VDD VPWR=VDD prefix=sky130_fd_sc_hd__ }
C {lab_pin.sym} 230 310 0 0 {name=l25 sig_type=std_logic lab=phi2_b}
C {lab_pin.sym} 230 330 0 0 {name=l26 sig_type=std_logic lab=LSB0}
C {lab_pin.sym} 410 310 0 1 {name=l27 sig_type=std_logic lab=D0}
C {iopin.sym} -460 -240 0 0 {name=p1 lab=VDD}
C {iopin.sym} -460 -200 0 0 {name=p2 lab=GND}
C {ipin.sym} -460 -160 0 0 {name=p3 lab=phi1_b}
C {ipin.sym} -460 -120 0 0 {name=p4 lab=phi2_b}
C {ipin.sym} -460 -80 0 0 {name=p5 lab=MSB2}
C {ipin.sym} -460 -40 0 0 {name=p6 lab=MSB1}
C {ipin.sym} -460 0 0 0 {name=p7 lab=MSB0}
C {ipin.sym} -460 40 0 0 {name=p8 lab=LSB2}
C {ipin.sym} -460 80 0 0 {name=p9 lab=LSB1}
C {ipin.sym} -460 120 0 0 {name=p10 lab=LSB0}
C {opin.sym} -460 180 0 0 {name=p11 lab=DAC_B2}
C {opin.sym} -460 220 0 0 {name=p12 lab=DAC_B1}
C {opin.sym} -460 260 0 0 {name=p13 lab=DAC_B0}
C {opin.sym} -460 320 0 0 {name=p14 lab=D5}
C {opin.sym} -460 360 0 0 {name=p15 lab=D4}
C {opin.sym} -460 400 0 0 {name=p16 lab=D3}
C {opin.sym} -460 440 0 0 {name=p17 lab=D2}
C {opin.sym} -460 480 0 0 {name=p18 lab=D1}
C {opin.sym} -460 520 0 0 {name=p19 lab=D0}
