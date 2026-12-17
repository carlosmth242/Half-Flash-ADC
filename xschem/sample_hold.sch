v {xschem version=3.4.4 file_version=1.2
}
G {}
K {}
V {}
S {}
E {}
N -60 -240 -40 -240 {
lab=Vin}
N -60 -240 -60 -80 {
lab=Vin}
N -60 -80 -40 -80 {
lab=Vin}
N 20 -80 40 -80 {
lab=B}
N 40 -240 40 -80 {
lab=B}
N 20 -240 40 -240 {
lab=B}
N 220 -240 240 -240 {
lab=VCM}
N 240 -240 240 -80 {
lab=VCM}
N 220 -80 240 -80 {
lab=VCM}
N 140 -80 160 -80 {
lab=X}
N 140 -240 140 -80 {
lab=X}
N 140 -240 160 -240 {
lab=X}
N 400 -240 420 -240 {
lab=VDAC}
N 400 -240 400 -80 {
lab=VDAC}
N 400 -80 420 -80 {
lab=VDAC}
N 480 -80 500 -80 {
lab=B}
N 500 -240 500 -80 {
lab=B}
N 480 -240 500 -240 {
lab=B}
C {sky130_fd_pr/nfet_01v8_lvt.sym} -10 -60 3 0 {name=M1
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
C {sky130_fd_pr/pfet_01v8_lvt.sym} -10 -260 1 0 {name=M2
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
C {sky130_fd_pr/nfet_01v8_lvt.sym} 190 -60 3 0 {name=M3
W=0.42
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
C {sky130_fd_pr/pfet_01v8_lvt.sym} 190 -260 1 0 {name=M4
W=1.29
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
C {sky130_fd_pr/nfet_01v8_lvt.sym} 450 -60 3 0 {name=M5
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
C {sky130_fd_pr/pfet_01v8_lvt.sym} 450 -260 1 0 {name=M6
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
C {sky130_fd_pr/cap_mim_m3_1.sym} -240 110 0 0 {name=C1 model=cap_mim_m3_1 W=9.85 L=9.85 MF=8 spiceprefix=X}
C {ipin.sym} -60 -170 0 0 {name=p1 lab=Vin}
C {ipin.sym} 240 -170 2 0 {name=p2 lab=VCM}
C {ipin.sym} 400 -170 0 0 {name=p3 lab=VDAC}
C {ipin.sym} -10 -40 3 0 {name=p4 lab=phi1}
C {ipin.sym} -10 -280 1 0 {name=p5 lab=phi1_b}
C {ipin.sym} 190 -40 3 0 {name=p6 lab=phi1e}
C {ipin.sym} 190 -280 1 0 {name=p7 lab=phi1e_b}
C {ipin.sym} 450 -280 1 0 {name=p9 lab=phi2_b}
C {opin.sym} 140 -170 2 0 {name=p10 lab=X}
C {iopin.sym} 0 30 0 0 {name=p11 lab=VDD}
C {iopin.sym} 0 60 0 0 {name=p12 lab=GND}
C {lab_pin.sym} 40 -170 2 0 {name=p15 sig_type=std_logic lab=B}
C {lab_pin.sym} 500 -170 2 0 {name=p13 sig_type=std_logic lab=B}
C {ipin.sym} 450 -40 3 0 {name=p18 lab=phi2}
C {lab_pin.sym} -240 80 1 0 {name=p20 sig_type=std_logic lab=X}
C {lab_pin.sym} -240 140 3 0 {name=p21 sig_type=std_logic lab=B}
N -10 -80 -10 -110 {lab=GND}
C {lab_pin.sym} -10 -110 1 0 {name=p22 sig_type=std_logic lab=GND}
N -10 -240 -10 -210 {lab=VDD}
C {lab_pin.sym} -10 -210 3 0 {name=p23 sig_type=std_logic lab=VDD}
N 190 -80 190 -110 {lab=GND}
C {lab_pin.sym} 190 -110 1 0 {name=p24 sig_type=std_logic lab=GND}
N 190 -240 190 -210 {lab=VDD}
C {lab_pin.sym} 190 -210 3 0 {name=p25 sig_type=std_logic lab=VDD}
N 450 -80 450 -110 {lab=GND}
C {lab_pin.sym} 450 -110 1 0 {name=p26 sig_type=std_logic lab=GND}
N 450 -240 450 -210 {lab=VDD}
C {lab_pin.sym} 450 -210 3 0 {name=p27 sig_type=std_logic lab=VDD}
