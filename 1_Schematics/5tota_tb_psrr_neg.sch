v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 580 -230 580 -210 {
lab=GND}
N 660 -230 660 -210 {
lab=GND}
N 660 -310 660 -290 {
lab=v_ss}
N 1360 -460 1360 -310 {
lab=v_ss}
N 960 -530 1030 -530 {
lab=v_inn}
N 760 -440 760 -310 {
lab=v_ss}
N 660 -310 760 -310 {
lab=v_ss}
N 760 -590 760 -500 {
lab=v_inp}
N 580 -560 580 -290 {
lab=v_dd}
N 1080 -310 1360 -310 {
lab=v_ss}
N 760 -590 1030 -590 {
lab=v_inp}
N 960 -530 960 -470 {lab=v_inn}
N 1360 -560 1360 -520 {lab=v_out}
N 1030 -590 1030 -580 {lab=v_inp}
N 1030 -540 1030 -530 {lab=v_inn}
N 960 -310 1080 -310 {
lab=v_ss}
N 1080 -520 1080 -310 {lab=v_ss}
N 1160 -560 1360 -560 {lab=v_out}
N 700 -560 1030 -560 {lab=#net1}
N 580 -560 640 -560 {lab=v_dd}
N 580 -690 580 -560 {
lab=v_dd}
N 1080 -690 1080 -600 {lab=v_dd}
N 580 -690 1080 -690 {
lab=v_dd}
N 960 -410 960 -310 {lab=v_ss}
N 760 -310 960 -310 {
lab=v_ss}
C {devices/code_shown.sym} 60 -30 0 0 {name=MODEL only_toplevel=true
format="tcleval( @value )"
value=".lib cornerMOSlv.lib mos_tt
"}
C {devices/code_shown.sym} 50 -1270 0 0 {name=NGSPICE only_toplevel=true 
value=".temp 27

.control
option sparse
save all

* DC operating point
op

print v(v_inp) v(v_inn)
print v(v_out)
print v(x1.tail)

let power_uw = -v(v_dd)*i(Vdd)*1e6
print power_uw

write @schname\\\\.raw
set appendwrite

* Negative supply excitation
ac dec 101 10 1G

* Ground-referenced supply-to-output gain
let aps_neg = v(v_out)/v(v_ss)
let aps_neg_mag = mag(aps_neg)
let aps_neg_db = db(aps_neg)

* Low-frequency measurements
meas ac aps_dc FIND aps_neg_mag AT=10
meas ac aps_dc_db FIND aps_neg_db AT=10

* Previously measured differential gain
let ad_dc = 32.06138

* Input-referred PSRR-
let psrr_linear = ad_dc/aps_dc
let psrr_db = 20*log10(psrr_linear)

* Output-referred rejection
let supply_rejection_db = -aps_neg_db

* Output response relative to VSS
let aps_relative = (v(v_out)-v(v_ss))/v(v_ss)
let aps_relative_db = db(aps_relative)

echo ===== PSRR NEGATIVE RESULTS =====

print ad_dc
print aps_dc
print aps_dc_db
print psrr_linear
print psrr_db

plot aps_neg_db
plot supply_rejection_db
plot aps_relative_db

write @schname\\\\.raw

.endc"}
C {devices/vsource.sym} 580 -260 0 0 {name=Vdd value="dc 1.2 ac 0"}
C {devices/gnd.sym} 580 -210 0 0 {name=l3 lab=GND}
C {devices/title.sym} 220 40 0 0 {name=l5 author="(c) 2026 hrishikesh Pangavhane, Apache-2.0 license"}
C {devices/launcher.sym} 560 -90 0 0 {name=h2
descr="simulate" 
tclcommand="xschem save; xschem netlist; xschem simulate"
}
C {devices/launcher.sym} 800 -90 0 0 {name=h3
descr="annotate OP" 
tclcommand="set show_hidden_texts 1; xschem annotate_op $netlist_dir/5tota_tb_psrr.raw"}
C {devices/lab_pin.sym} 580 -310 0 0 {name=p2 sig_type=std_logic lab=v_dd}
C {devices/vsource.sym} 660 -260 0 0 {name=Vss value="dc 0 ac 1"}
C {devices/gnd.sym} 660 -210 0 0 {name=l1 lab=GND}
C {devices/lab_pin.sym} 660 -310 0 0 {name=p1 sig_type=std_logic lab=v_ss}
C {devices/capa.sym} 1360 -490 0 0 {name=C1
value=2p}
C {devices/lab_wire.sym} 1360 -560 0 0 {name=p3 sig_type=std_logic lab=v_out}
C {devices/vsource.sym} 760 -470 0 0 {name=v_inp value="dc 0.375 ac 0"}
C {devices/lab_wire.sym} 820 -590 0 0 {name=p4 sig_type=std_logic lab=v_inp}
C {devices/isource.sym} 670 -560 3 0 {name=I0 value="29.93u pwl(0 0 10u 0 11u 29.93u)"}
C {devices/spice_probe.sym} 880 -590 0 0 {name=p5 attrs=""}
C {devices/spice_probe.sym} 1240 -560 0 0 {name=p6 attrs=""}
C {devices/vsource.sym} 960 -440 0 0 {name=v_inn value="dc 0.375 ac 0"}
C {5tota.sym} 1180 -560 0 0 {name=x1}
C {devices/lab_wire.sym} 960 -530 0 0 {name=p7 sig_type=std_logic lab=v_inn}
C {devices/code_shown.sym} 1050 -110 0 0 {name=SAVE only_toplevel=true
format="tcleval( @value )"
value=".include 5tota_tb_ac.save"
"}
