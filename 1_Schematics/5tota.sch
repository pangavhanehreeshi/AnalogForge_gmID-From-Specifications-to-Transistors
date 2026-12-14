v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 990 -610 1050 -610 {
lab=#net1}
N 910 -560 910 -520 {
lab=#net1}
N 910 -560 990 -560 {
lab=#net1}
N 910 -580 910 -560 {
lab=#net1}
N 990 -610 990 -560 {
lab=#net1}
N 730 -150 730 -60 {
lab=vss}
N 990 -150 990 -60 {
lab=vss}
N 730 -60 990 -60 {
lab=vss}
N 990 -180 1050 -180 {
lab=vss}
N 1050 -180 1050 -60 {
lab=vss}
N 990 -60 1050 -60 {
lab=vss}
N 670 -180 730 -180 {
lab=vss}
N 670 -180 670 -60 {
lab=vss}
N 670 -60 730 -60 {
lab=vss}
N 910 -760 910 -640 {
lab=vdd}
N 910 -760 1090 -760 {
lab=vdd}
N 1090 -760 1090 -640 {
lab=vdd}
N 1090 -610 1150 -610 {
lab=vdd}
N 1150 -760 1150 -610 {
lab=vdd}
N 1090 -760 1150 -760 {
lab=vdd}
N 850 -610 910 -610 {
lab=vdd}
N 850 -760 850 -610 {
lab=vdd}
N 850 -760 910 -760 {
lab=vdd}
N 1050 -490 1090 -490 {
lab=vss}
N 1090 -540 1090 -520 {
lab=vout}
N 910 -460 910 -420 {
lab=tail}
N 990 -420 1090 -420 {
lab=tail}
N 1090 -460 1090 -420 {
lab=tail}
N 910 -490 1050 -490 {
lab=vss}
N 910 -420 990 -420 {
lab=tail}
N 810 -180 950 -180 {
lab=ibias}
N 1170 -490 1170 -400 {
lab=vinn}
N 1050 -490 1050 -180 {
lab=vss}
N 990 -420 990 -210 {
lab=tail}
N 730 -260 730 -210 {
lab=ibias}
N 950 -610 990 -610 {
lab=#net1}
N 250 -340 730 -340 {lab=ibias}
N 250 -490 870 -490 {lab=vinp}
N 250 -60 670 -60 {lab=vss}
N 250 -760 850 -760 {lab=vdd}
N 1130 -490 1170 -490 {
lab=vinn}
N 250 -400 1170 -400 {lab=vinn}
N 1090 -540 1230 -540 {lab=vout}
N 1090 -580 1090 -540 {
lab=vout}
N 730 -260 810 -260 {lab=ibias}
N 730 -340 730 -260 {
lab=ibias}
N 810 -260 810 -180 {lab=ibias}
N 770 -180 810 -180 {
lab=ibias}
C {devices/title.sym} 250 70 0 0 {name=l5 author="(c) 2026 Hrishikesh Pangavhane, Apache-2.0 license"}
C {devices/ipin.sym} 250 -340 0 0 {name=p1 lab=ibias}
C {devices/iopin.sym} 250 -760 0 1 {name=p2 lab=vdd}
C {devices/iopin.sym} 250 -60 0 1 {name=p3 lab=vss}
C {devices/ipin.sym} 250 -490 0 0 {name=p4 lab=vinp}
C {devices/ipin.sym} 250 -400 0 0 {name=p5 lab=vinn}
C {devices/opin.sym} 1230 -540 0 0 {name=p6 lab=vout}
C {devices/lab_wire.sym} 990 -340 0 0 {name=p11 sig_type=std_logic lab=tail}
C {sg13g2_pr/sg13_lv_pmos.sym} 1070 -610 0 0 {name=M4
l=0.5u
w=105.12u
ng=22
m=1
model=sg13_lv_pmos
spiceprefix=X

}
C {sg13g2_pr/sg13_lv_pmos.sym} 930 -610 0 1 {name=M3
l=0.5u
w=105.12u
ng=22
m=1
model=sg13_lv_pmos
spiceprefix=X
}
C {sg13g2_pr/sg13_lv_nmos.sym} 890 -490 0 0 {name=M1
l=1u
w=60.44u
ng=13
m=1
mm_ok=1
model=sg13_lv_nmos
spiceprefix=X
}
C {sg13g2_pr/sg13_lv_nmos.sym} 1110 -490 0 1 {name=M2
l=1u
w=60.44u
ng=13
m=1
mm_ok=1
model=sg13_lv_nmos
spiceprefix=X
}
C {sg13g2_pr/sg13_lv_nmos.sym} 970 -180 0 0 {name=M5
l=1u
w=17.86u
ng=4
m=1
mm_ok=1
model=sg13_lv_nmos
spiceprefix=X
}
C {sg13g2_pr/sg13_lv_nmos.sym} 750 -180 0 1 {name=M6
l=1u
w=17.86u
ng=4
m=1
mm_ok=1
model=sg13_lv_nmos
spiceprefix=X
}
C {sg13g2_pr/annotate_fet_params.sym} 1400 -620 0 0 {name=annot6 ref=M3}
C {sg13g2_pr/annotate_fet_params.sym} 1510 -620 0 0 {name=annot4 ref=M4}
C {sg13g2_pr/annotate_fet_params.sym} 1400 -470 0 0 {name=annot5 ref=M1}
C {sg13g2_pr/annotate_fet_params.sym} 1510 -470 0 0 {name=annot2 ref=M2}
C {sg13g2_pr/annotate_fet_params.sym} 1460 -300 0 0 {name=annot3 ref=M5}
