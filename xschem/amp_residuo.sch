v {xschem version=3.4.4 file_version=1.2
}
G {}
K {}
V {}
S {}
E {}
T {Amplificador de residuo: opamp de Villa + Cf + Sa (phi1, Cf a VREFL) + Sb (phi2, Cf a Vres)} -300 -420 0 0 0.4 0.4 {}
C {opamp_b1.sym} 300 100 0 0 {name=xop}
C {lab_pin.sym} 150 70 0 0 {name=l1 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 150 90 0 0 {name=l2 sig_type=std_logic lab=GND}
C {lab_pin.sym} 150 110 0 0 {name=l3 sig_type=std_logic lab=X}
C {lab_pin.sym} 150 130 0 0 {name=l4 sig_type=std_logic lab=VCM}
C {lab_pin.sym} 450 70 0 1 {name=l5 sig_type=std_logic lab=Vres}
C {sky130_fd_pr/cap_mim_m3_1.sym} 0 -200 0 0 {name=Cf model=cap_mim_m3_1 W=9.85 L=9.85 MF=1 spiceprefix=X}
C {lab_pin.sym} 0 -230 1 0 {name=l6 sig_type=std_logic lab=X}
C {lab_pin.sym} 0 -170 3 0 {name=l7 sig_type=std_logic lab=ncf}
C {sky130_fd_pr/nfet_01v8_lvt.sym} 200 -250 0 0 {name=MSan
W=2.8
L=0.15
nf=1
mult=1
ad="'int((nf+1)/2) * W/nf * 0.29'"
pd="'2*int((nf+1)/2) * (W/nf + 0.29)'"
as="'int((nf+2)/2) * W/nf * 0.29'"
ps="'2*int((nf+2)/2) * (W/nf + 0.29)'"
nrd="'0.29 / W'" nrs="'0.29 / W'"
sa=0 sb=0 sd=0
model=nfet_01v8_lvt
spiceprefix=X
}
C {lab_pin.sym} 220 -280 0 1 {name=l8 sig_type=std_logic lab=ncf}
C {lab_pin.sym} 220 -220 0 1 {name=l9 sig_type=std_logic lab=VREFL}
C {lab_pin.sym} 180 -250 0 0 {name=l10 sig_type=std_logic lab=phi1}
C {lab_pin.sym} 220 -250 0 1 {name=l11 sig_type=std_logic lab=GND}
C {sky130_fd_pr/pfet_01v8_lvt.sym} 340 -250 0 0 {name=MSap
W=8.6
L=0.35
nf=1
mult=1
ad="'int((nf+1)/2) * W/nf * 0.29'"
pd="'2*int((nf+1)/2) * (W/nf + 0.29)'"
as="'int((nf+2)/2) * W/nf * 0.29'"
ps="'2*int((nf+2)/2) * (W/nf + 0.29)'"
nrd="'0.29 / W'" nrs="'0.29 / W'"
sa=0 sb=0 sd=0
model=pfet_01v8_lvt
spiceprefix=X
}
C {lab_pin.sym} 360 -280 0 1 {name=l12 sig_type=std_logic lab=ncf}
C {lab_pin.sym} 360 -220 0 1 {name=l13 sig_type=std_logic lab=VREFL}
C {lab_pin.sym} 320 -250 0 0 {name=l14 sig_type=std_logic lab=phi1_b}
C {lab_pin.sym} 360 -250 0 1 {name=l15 sig_type=std_logic lab=VDD}
T {Sa} 240 -320 0 0 0.35 0.35 {}
C {sky130_fd_pr/nfet_01v8_lvt.sym} 550 -250 0 0 {name=MSbn
W=2.8
L=0.15
nf=1
mult=1
ad="'int((nf+1)/2) * W/nf * 0.29'"
pd="'2*int((nf+1)/2) * (W/nf + 0.29)'"
as="'int((nf+2)/2) * W/nf * 0.29'"
ps="'2*int((nf+2)/2) * (W/nf + 0.29)'"
nrd="'0.29 / W'" nrs="'0.29 / W'"
sa=0 sb=0 sd=0
model=nfet_01v8_lvt
spiceprefix=X
}
C {lab_pin.sym} 570 -280 0 1 {name=l16 sig_type=std_logic lab=ncf}
C {lab_pin.sym} 570 -220 0 1 {name=l17 sig_type=std_logic lab=Vres}
C {lab_pin.sym} 530 -250 0 0 {name=l18 sig_type=std_logic lab=phi2}
C {lab_pin.sym} 570 -250 0 1 {name=l19 sig_type=std_logic lab=GND}
C {sky130_fd_pr/pfet_01v8_lvt.sym} 690 -250 0 0 {name=MSbp
W=8.6
L=0.35
nf=1
mult=1
ad="'int((nf+1)/2) * W/nf * 0.29'"
pd="'2*int((nf+1)/2) * (W/nf + 0.29)'"
as="'int((nf+2)/2) * W/nf * 0.29'"
ps="'2*int((nf+2)/2) * (W/nf + 0.29)'"
nrd="'0.29 / W'" nrs="'0.29 / W'"
sa=0 sb=0 sd=0
model=pfet_01v8_lvt
spiceprefix=X
}
C {lab_pin.sym} 710 -280 0 1 {name=l20 sig_type=std_logic lab=ncf}
C {lab_pin.sym} 710 -220 0 1 {name=l21 sig_type=std_logic lab=Vres}
C {lab_pin.sym} 670 -250 0 0 {name=l22 sig_type=std_logic lab=phi2_b}
C {lab_pin.sym} 710 -250 0 1 {name=l23 sig_type=std_logic lab=VDD}
T {Sb} 590 -320 0 0 0.35 0.35 {}
C {ipin.sym} -300 -300 0 0 {name=p1 lab=X}
C {ipin.sym} -300 -270 0 0 {name=p2 lab=VCM}
C {ipin.sym} -300 -240 0 0 {name=p3 lab=VREFL}
C {ipin.sym} -300 -210 0 0 {name=p4 lab=phi1}
C {ipin.sym} -300 -180 0 0 {name=p5 lab=phi1_b}
C {ipin.sym} -300 -150 0 0 {name=p6 lab=phi2}
C {ipin.sym} -300 -120 0 0 {name=p7 lab=phi2_b}
C {opin.sym} -300 -90 0 0 {name=p8 lab=Vres}
C {iopin.sym} -300 -60 0 0 {name=p9 lab=VDD}
C {iopin.sym} -300 -30 0 0 {name=p10 lab=GND}
