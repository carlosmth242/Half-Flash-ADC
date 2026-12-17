v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -30 100 -20 100 {
lab=nbias}
N -70 60 -20 60 {lab=nbias}
N -20 60 -20 100 {lab=nbias}
N -70 60 -70 70 {lab=nbias}
N -20 100 40 100 {lab=nbias}
N 30 60 80 60 {lab=pbias}
N 80 60 80 70 {lab=pbias}
N 30 30 30 60 {lab=pbias}
N -30 30 40 30 {lab=pbias}
N 60 190 80 190 {lab=GND}
N 60 160 60 190 {lab=GND}
N -290 60 -290 70 {lab=#net1}
N -290 60 -230 60 {lab=#net1}
N -230 30 -230 60 {lab=#net1}
N -250 30 -230 30 {lab=#net1}
N -250 100 -250 160 {lab=nbias}
N -210 160 -20 160 {lab=nbias}
N -20 100 -20 160 {lab=nbias}
N -250 160 -210 160 {lab=nbias}
N -190 90 -190 100 {lab=nbias}
N -190 100 -140 100 {lab=nbias}
N -140 70 -140 100 {lab=nbias}
N -140 70 -70 70 {lab=nbias}
N -190 -50 -190 30 {lab=pbias}
N -190 -50 -0 -50 {lab=pbias}
N 0 -50 0 30 {lab=pbias}
N 10 100 10 130 {lab=nbias}
N -290 -30 -290 -0 {lab=VDD}
N -360 100 -290 100 {lab=GND}
N -290 130 -290 150 {lab=GND}
N -170 60 -170 120 {lab=GND}
N -190 60 -170 60 {lab=GND}
N 80 190 80 230 {lab=GND}
N 80 100 100 100 {lab=GND}
N 100 100 100 220 {lab=GND}
N 80 220 100 220 {lab=GND}
N -70 -20 -70 -0 {lab=VDD}
N 80 -20 80 -0 {lab=VDD}
N 0 -80 0 -50 {lab=pbias}
N 0 -80 40 -80 {lab=pbias}
N 10 130 10 200 {lab=nbias}
C {sky130_fd_pr/nfet_01v8.sym} -50 100 0 1 {name=M19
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
C {sky130_fd_pr/nfet_01v8.sym} 60 100 0 0 {name=M29
W=24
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
C {sky130_fd_pr/pfet3_01v8.sym} -50 30 0 1 {name=M30
W=12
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
C {sky130_fd_pr/pfet3_01v8.sym} 60 30 0 0 {name=M31
W=12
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
C {sky130_fd_pr/res_xhigh_po.sym} 80 160 0 0 {name=R1
W=2.85
L=15.72
model=res_xhigh_po
spiceprefix=X
mult=1}
C {sky130_fd_pr/nfet_01v8.sym} -270 100 0 1 {name=M1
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
C {sky130_fd_pr/pfet3_01v8.sym} -270 30 0 1 {name=M2
W=1
L=20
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
C {sky130_fd_pr/nfet_01v8.sym} -210 60 0 0 {name=M3
W=1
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
C {ipin.sym} -290 -30 0 0 {name=p4 lab=VDD}
C {opin.sym} 40 -80 0 0 {name=p5 lab=pbias}
C {ipin.sym} -360 100 0 0 {name=p1 lab=GND}
C {opin.sym} 10 200 0 0 {name=p3 lab=nbias}
C {lab_pin.sym} -290 150 0 0 {name=p2 sig_type=std_logic lab=GND}
C {lab_pin.sym} -170 120 0 0 {name=p6 sig_type=std_logic lab=GND}
C {lab_pin.sym} -70 130 0 0 {name=p7 sig_type=std_logic lab=GND}
C {lab_pin.sym} -70 100 0 0 {name=p8 sig_type=std_logic lab=GND}
C {lab_pin.sym} 80 230 0 0 {name=p9 sig_type=std_logic lab=GND}
C {lab_pin.sym} -70 -20 0 0 {name=p10 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 80 -20 0 0 {name=p11 sig_type=std_logic lab=VDD}
