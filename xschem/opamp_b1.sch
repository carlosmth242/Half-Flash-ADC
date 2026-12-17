v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -500 -40 -500 -10 {lab=VDD}
N -500 10 -500 40 {lab=GND}
N -200 -10 -160 -10 {lab=pbias}
N -200 10 -160 10 {lab=nbias}
N 120 -300 120 -270 {lab=VDD}
N 40 -240 80 -240 {lab=pbias}
N 120 -210 120 -180 {lab=#net1}
N 40 -180 120 -180 {lab=#net1}
N 120 -180 200 -180 {lab=#net1}
N 40 -180 40 -150 {lab=#net1}
N 200 -180 200 -150 {lab=#net1}
N 40 -150 40 -120 {lab=#net1}
N 200 -150 200 -120 {lab=#net1}
N -40 -120 0 -120 {lab=Vinn}
N 240 -120 280 -120 {lab=Vinp}
N 40 -90 40 0 {lab=#net2}
N 40 -20 80 -20 {lab=#net2}
N 80 -20 80 30 {lab=#net2}
N 80 30 160 30 {lab=#net2}
N 40 30 40 60 {lab=GND}
N 40 60 40 100 {lab=GND}
N 200 30 200 60 {lab=GND}
N 200 60 200 100 {lab=GND}
N 40 100 200 100 {lab=GND}
N 200 100 460 100 {lab=GND}
N 200 -90 200 0 {lab=#net3}
N 200 -50 250 -50 {lab=#net3}
N 250 -50 250 30 {lab=#net3}
N 250 30 420 30 {lab=#net3}
N 250 -100 250 -50 {lab=#net3}
N 250 -100 310 -100 {lab=#net3}
N 310 -40 310 -20 {lab=#net4}
N 270 -70 290 -70 {lab=GND}
N 310 40 380 40 {lab=Vout}
N 380 -60 380 40 {lab=Vout}
N 380 -60 460 -60 {lab=Vout}
N 460 -300 460 -180 {lab=VDD}
N 120 -300 460 -300 {lab=VDD}
N 400 -150 420 -150 {lab=pbias}
N 460 -120 460 -60 {lab=Vout}
N 460 -60 460 0 {lab=Vout}
N 460 -60 540 -60 {lab=Vout}
N 460 30 460 60 {lab=GND}
N 460 60 460 100 {lab=GND}
C {beta_multiplier.sym} -350 0 0 0 {name=x1}
C {lab_pin.sym} -500 -40 0 0 {name=p1 sig_type=std_logic lab=VDD}
C {lab_pin.sym} -500 40 0 0 {name=p2 sig_type=std_logic lab=GND}
C {lab_pin.sym} -160 -10 0 1 {name=p3 sig_type=std_logic lab=pbias}
C {lab_pin.sym} -160 10 0 1 {name=p4 sig_type=std_logic lab=nbias}
C {lab_pin.sym} 40 -240 0 0 {name=p5 sig_type=std_logic lab=pbias}
C {lab_pin.sym} 400 -150 0 0 {name=p6 sig_type=std_logic lab=pbias}
C {lab_pin.sym} 270 -70 0 0 {name=p7 sig_type=std_logic lab=GND}
C {ipin.sym} 120 -300 0 0 {name=p8 lab=VDD}
C {ipin.sym} 200 100 0 0 {name=p9 lab=GND}
C {ipin.sym} -40 -120 0 0 {name=p10 lab=Vinn}
C {ipin.sym} 280 -120 0 1 {name=p11 lab=Vinp}
C {opin.sym} 540 -60 0 0 {name=p12 lab=Vout}
C {sky130_fd_pr/pfet3_01v8.sym} 100 -240 0 0 {name=M5
W=24
L=1
body=VDD
nf=1
mult=1
ad="'int((nf+1)/2) * W/nf * 0.29'"
pd="'2*int((nf+1)/2) * (W/nf + 0.29)'"
as="'int((nf+2)/2) * W/nf * 0.29'"
ps="'2*int((nf+2)/2) * (W/nf + 0.29)'"
nrd="'0.29 / W'" nrs="'0.29 / W'"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/pfet_01v8_lvt.sym} 20 -120 0 0 {name=M1
W=80
L=0.5
nf=8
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
C {sky130_fd_pr/pfet_01v8_lvt.sym} 220 -120 0 1 {name=M2
W=80
L=0.5
nf=8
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
C {sky130_fd_pr/nfet_01v8.sym} 60 30 0 1 {name=M3
W=6
L=1
nf=1
mult=1
ad="'int((nf+1)/2) * W/nf * 0.29'"
pd="'2*int((nf+1)/2) * (W/nf + 0.29)'"
as="'int((nf+2)/2) * W/nf * 0.29'"
ps="'2*int((nf+2)/2) * (W/nf + 0.29)'"
nrd="'0.29 / W'" nrs="'0.29 / W'"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/nfet_01v8.sym} 180 30 0 0 {name=M4
W=6
L=1
nf=1
mult=1
ad="'int((nf+1)/2) * W/nf * 0.29'"
pd="'2*int((nf+1)/2) * (W/nf + 0.29)'"
as="'int((nf+2)/2) * W/nf * 0.29'"
ps="'2*int((nf+2)/2) * (W/nf + 0.29)'"
nrd="'0.29 / W'" nrs="'0.29 / W'"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/res_high_po.sym} 310 -70 0 0 {name=R1
W=1.41
L=42.15
model=res_high_po
spiceprefix=X
mult=1}
C {sky130_fd_pr/cap_mim_m3_1.sym} 310 10 0 0 {name=C1
model=cap_mim_m3_1
W=12.1
L=12.1
MF=1
spiceprefix=X}
C {sky130_fd_pr/pfet3_01v8.sym} 440 -150 0 0 {name=M7
W=88
L=1
body=VDD
nf=1
mult=1
ad="'int((nf+1)/2) * W/nf * 0.29'"
pd="'2*int((nf+1)/2) * (W/nf + 0.29)'"
as="'int((nf+2)/2) * W/nf * 0.29'"
ps="'2*int((nf+2)/2) * (W/nf + 0.29)'"
nrd="'0.29 / W'" nrs="'0.29 / W'"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/nfet_01v8.sym} 440 30 0 0 {name=M6
W=44
L=1
nf=1
mult=1
ad="'int((nf+1)/2) * W/nf * 0.29'"
pd="'2*int((nf+1)/2) * (W/nf + 0.29)'"
as="'int((nf+2)/2) * W/nf * 0.29'"
ps="'2*int((nf+2)/2) * (W/nf + 0.29)'"
nrd="'0.29 / W'" nrs="'0.29 / W'"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
