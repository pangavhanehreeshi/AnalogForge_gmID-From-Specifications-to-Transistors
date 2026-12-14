v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 740 -170 740 -150 {
lab=GND}
N 820 -170 820 -150 {
lab=GND}
N 820 -250 820 -230 {
lab=v_ss}
N 920 -380 920 -250 {
lab=v_ss}
N 820 -250 920 -250 {
lab=v_ss}
N 920 -480 920 -440 {
lab=Vcm}
N 740 -500 740 -230 {
lab=v_dd}
N 920 -530 1190 -530 {
lab=Vcm}
N 1190 -530 1190 -520 {lab=Vcm}
N 1240 -460 1240 -250 {lab=v_ss}
N 860 -500 1190 -500 {lab=#net1}
N 740 -500 800 -500 {lab=v_dd}
N 740 -630 740 -500 {
lab=v_dd}
N 1240 -630 1240 -540 {lab=v_dd}
N 740 -630 1240 -630 {
lab=v_dd}
N 920 -250 1240 -250 {
lab=v_ss}
N 920 -480 1190 -480 {lab=Vcm}
N 920 -530 920 -480 {
lab=Vcm}
N 1450 -500 1450 -430 {lab=v_out}
N 1320 -500 1450 -500 {lab=v_out}
N 1450 -370 1450 -250 {lab=v_ss}
N 1240 -250 1450 -250 {
lab=v_ss}
C {devices/code_shown.sym} 220 30 0 0 {name=MODEL only_toplevel=true
format="tcleval( @value )"
value=".lib cornerMOSlv.lib mos_tt
"}
C {devices/code_shown.sym} 210 -1210 0 0 {name=NGSPICE only_toplevel=true 
value=".temp 27

.control
option sparse
save all

* Nominal operating point
op
write @schname\\\\.raw
set appendwrite

* Output voltage sweep
dc Vout_test 0 1.2 1m

* Drain currents in uA
let id_m2 = abs(@n.x1.xm2.nsg13_lv_nmos[ids])*1e6
let id_m4 = abs(@n.x1.xm4.nsg13_lv_pmos[ids])*1e6
let id_m5 = abs(@n.x1.xm5.nsg13_lv_nmos[ids])*1e6

plot id_m2 id_m4
plot id_m5

* NMOS saturation margin in mV
let margin_m2 = 1e3*(abs(@n.x1.xm2.nsg13_lv_nmos[vds])-abs(@n.x1.xm2.nsg13_lv_nmos[vdss]))

* PMOS saturation margin in mV
let margin_m4 = 1e3*(abs(@n.x1.xm4.nsg13_lv_pmos[vds])-abs(@n.x1.xm4.nsg13_lv_pmos[vdss]))

* Tail transistor saturation margin
let margin_m5 = 1e3*(abs(@n.x1.xm5.nsg13_lv_nmos[vds])-abs(@n.x1.xm5.nsg13_lv_nmos[vdss]))

let zero_line = 0*v(v_out)

plot margin_m2 margin_m4 zero_line
plot margin_m5 zero_line

* Output resistance estimate in kOhm
let ro_out = 1/((@n.x1.xm2.nsg13_lv_nmos[gds]+@n.x1.xm4.nsg13_lv_pmos[gds])*1e3)

plot ro_out

* Current delivered to the test voltage source
let iout_ua = i(Vout_test)*1e6

plot iout_ua

* Extract saturation-limited output boundaries
meas dc vout_min WHEN margin_m2=0 RISE=1
meas dc vout_max WHEN margin_m4=0 FALL=1

let swing_mv = (vout_max-vout_min)*1e3

echo ===== OUTPUT SWING RESULTS =====

print vout_min
print vout_max
print swing_mv

meas dc m5_margin_min MIN margin_m5 FROM=0.252951 TO=1.088193

meas dc m5_margin_nom FIND margin_m5 AT=0.85044

print m5_margin_min
print m5_margin_nom

plot margin_m5 zero_line

meas dc vout_min_m5 WHEN margin_m5=0 RISE=1

print vout_min_m5

write @schname\\\\.raw

.endc"}
C {devices/vsource.sym} 740 -200 0 0 {name=Vdd value=1.2}
C {devices/gnd.sym} 740 -150 0 0 {name=l3 lab=GND}
C {devices/title.sym} 380 100 0 0 {name=l5 author="(c) 2026 Hrishikesh Pangavhane, Apache-2.0 license"}
C {devices/launcher.sym} 720 -30 0 0 {name=h2
descr="simulate" 
tclcommand="xschem save; xschem netlist; xschem simulate"
}
C {devices/launcher.sym} 960 -30 0 0 {name=h3
descr="annotate OP" 
tclcommand="set show_hidden_texts 1; xschem annotate_op $netlist_dir/5tota_tb_output_swing.raw"
}
C {devices/lab_pin.sym} 740 -250 0 0 {name=p2 sig_type=std_logic lab=v_dd}
C {devices/vsource.sym} 820 -200 0 0 {name=Vss value=0}
C {devices/gnd.sym} 820 -150 0 0 {name=l1 lab=GND}
C {devices/lab_pin.sym} 820 -250 0 0 {name=p1 sig_type=std_logic lab=v_ss}
C {devices/vsource.sym} 920 -410 0 0 {name=v_inp value="dc 0.375 ac 0"}
C {devices/lab_wire.sym} 980 -530 0 0 {name=p4 sig_type=std_logic lab=Vcm}
C {devices/isource.sym} 830 -500 3 0 {name=I0 value="29.93u"}
C {devices/spice_probe.sym} 1040 -530 0 0 {name=p5 attrs=""}
C {devices/spice_probe.sym} 1400 -500 0 0 {name=p6 attrs=""}
C {5tota.sym} 1340 -500 0 0 {name=x1}
C {devices/code_shown.sym} 1210 -50 0 0 {name=SAVE only_toplevel=true
format="tcleval( @value )"
value=".include 5tota_tb_ac.save"
"}
C {devices/vsource.sym} 1450 -400 0 0 {name=Vout_test
value="dc 0.85044"}
C {devices/lab_wire.sym} 1450 -500 0 0 {name=p3 sig_type=std_logic lab=v_out}
