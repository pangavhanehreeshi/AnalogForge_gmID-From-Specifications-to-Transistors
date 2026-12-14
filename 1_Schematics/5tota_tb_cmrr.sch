v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 580 -220 580 -200 {
lab=GND}
N 660 -220 660 -200 {
lab=GND}
N 660 -300 660 -280 {
lab=v_ss}
N 1360 -450 1360 -300 {
lab=v_ss}
N 960 -520 1030 -520 {
lab=v_inn}
N 760 -430 760 -300 {
lab=v_ss}
N 660 -300 760 -300 {
lab=v_ss}
N 760 -580 760 -490 {
lab=v_inp}
N 580 -550 580 -280 {
lab=v_dd}
N 1080 -300 1360 -300 {
lab=v_ss}
N 760 -580 1030 -580 {
lab=v_inp}
N 960 -520 960 -460 {lab=v_inn}
N 1360 -550 1360 -510 {lab=v_out}
N 1030 -580 1030 -570 {lab=v_inp}
N 1030 -530 1030 -520 {lab=v_inn}
N 960 -300 1080 -300 {
lab=v_ss}
N 1080 -510 1080 -300 {lab=v_ss}
N 1160 -550 1360 -550 {lab=v_out}
N 700 -550 1030 -550 {lab=#net1}
N 580 -550 640 -550 {lab=v_dd}
N 580 -680 580 -550 {
lab=v_dd}
N 1080 -680 1080 -590 {lab=v_dd}
N 580 -680 1080 -680 {
lab=v_dd}
N 960 -400 960 -300 {lab=v_ss}
N 760 -300 960 -300 {
lab=v_ss}
C {devices/code_shown.sym} 60 -20 0 0 {name=MODEL only_toplevel=true
format="tcleval( @value )"
value=".lib cornerMOSlv.lib mos_tt
"}
C {devices/code_shown.sym} 50 -1260 0 0 {name=NGSPICE only_toplevel=true 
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

* Common-mode AC analysis
ac dec 101 10 1G

* Common-mode input
let vcm = (v(v_inp)+v(v_inn))/2

* Common-mode gain
let acm = v(v_out)/vcm
let acm_mag = mag(acm)
let acm_db = db(acm)

* Low-frequency common-mode gain
meas ac acm_dc FIND acm_mag AT=10
meas ac acm_dc_db FIND acm_db AT=10

* Differential gain from open-loop testbench
let ad_dc = 32.06138

* Low-frequency CMRR
let cmrr_linear = ad_dc/acm_dc
let cmrr_db = 20*log10(cmrr_linear)

echo ===== CMRR RESULTS =====

print ad_dc
print acm_dc
print acm_dc_db
print cmrr_linear
print cmrr_db

* Common-mode frequency response
plot acm_db

write @schname\\\\.raw

.endc"}
C {devices/vsource.sym} 580 -250 0 0 {name=Vdd value=1.2}
C {devices/gnd.sym} 580 -200 0 0 {name=l3 lab=GND}
C {devices/title.sym} 220 50 0 0 {name=l5 author="(c) 2026 Hrishikesh Pangavhane, Apache-2.0 license"}
C {devices/launcher.sym} 560 -80 0 0 {name=h2
descr="simulate" 
tclcommand="xschem save; xschem netlist; xschem simulate"
}
C {devices/launcher.sym} 800 -80 0 0 {name=h3
descr="annotate OP" 
tclcommand="set show_hidden_texts 1; xschem annotate_op $netlist_dir/5tota_tb_cmrr.raw"
}
C {devices/lab_pin.sym} 580 -300 0 0 {name=p2 sig_type=std_logic lab=v_dd}
C {devices/vsource.sym} 660 -250 0 0 {name=Vss value=0}
C {devices/gnd.sym} 660 -200 0 0 {name=l1 lab=GND}
C {devices/lab_pin.sym} 660 -300 0 0 {name=p1 sig_type=std_logic lab=v_ss}
C {devices/capa.sym} 1360 -480 0 0 {name=C1
value=2p}
C {devices/lab_wire.sym} 1360 -550 0 0 {name=p3 sig_type=std_logic lab=v_out}
C {devices/vsource.sym} 760 -460 0 0 {name=v_inp value="dc 0.375 ac 1 0"}
C {devices/lab_wire.sym} 820 -580 0 0 {name=p4 sig_type=std_logic lab=v_inp}
C {devices/isource.sym} 670 -550 3 0 {name=I0 value="29.93u pwl(0 0 10u 0 11u 29.93u)"}
C {devices/spice_probe.sym} 880 -580 0 0 {name=p5 attrs=""}
C {devices/spice_probe.sym} 1240 -550 0 0 {name=p6 attrs=""}
C {devices/vsource.sym} 960 -430 0 0 {name=v_inn value="dc 0.375 ac 1 0"}
C {5tota.sym} 1180 -550 0 0 {name=x1}
C {devices/lab_wire.sym} 960 -520 0 0 {name=p7 sig_type=std_logic lab=v_inn}
C {devices/code_shown.sym} 1050 -100 0 0 {name=SAVE only_toplevel=true
format="tcleval( @value )"
value=".include 5tota_tb_ac.save"
"}
