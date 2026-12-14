v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 580 -140 580 -120 {
lab=GND}
N 660 -140 660 -120 {
lab=GND}
N 660 -220 660 -200 {
lab=v_ss}
N 1360 -370 1360 -220 {
lab=v_ss}
N 760 -350 760 -220 {
lab=v_ss}
N 660 -220 760 -220 {
lab=v_ss}
N 760 -440 760 -410 {
lab=v_cm}
N 580 -470 580 -200 {
lab=v_dd}
N 1080 -220 1360 -220 {
lab=v_ss}
N 760 -500 1030 -500 {
lab=v_cm}
N 1360 -470 1360 -430 {lab=v_out}
N 1030 -500 1030 -490 {lab=v_cm}
N 1030 -450 1030 -440 {lab=v_cm}
N 1080 -430 1080 -220 {lab=v_ss}
N 1160 -470 1360 -470 {lab=v_out}
N 700 -470 1030 -470 {lab=#net1}
N 580 -470 640 -470 {lab=v_dd}
N 580 -600 580 -470 {
lab=v_dd}
N 1080 -600 1080 -510 {lab=v_dd}
N 580 -600 1080 -600 {
lab=v_dd}
N 760 -220 1080 -220 {
lab=v_ss}
N 760 -440 1030 -440 {lab=v_cm}
N 760 -500 760 -440 {
lab=v_cm}
C {devices/code_shown.sym} 60 60 0 0 {name=MODEL only_toplevel=true
format="tcleval( @value )"
value=".lib cornerMOSlv.lib mos_tt
"}
C {devices/code_shown.sym} -290 -1360 0 0 {name=NGSPICE only_toplevel=true 
value=".temp 27

.control
option sparse
save all

* Nominal operating point
op
write @schname\\\\.raw
set appendwrite

* Input common-mode voltage sweep
dc Vcm 0 1.2 1m

* Internal node voltages
plot v(v_cm) v(v_out) v(x1.tail)
plot v(x1.net1)

* Transistor drain currents in uA
let id_m1 = abs(@n.x1.xm1.nsg13_lv_nmos[ids])*1e6
let id_m2 = abs(@n.x1.xm2.nsg13_lv_nmos[ids])*1e6
let id_m5 = abs(@n.x1.xm5.nsg13_lv_nmos[ids])*1e6

plot id_m1 id_m2
plot id_m5

* M1 saturation margin in mV
let margin_m1 = 1e3*(abs(@n.x1.xm1.nsg13_lv_nmos[vds])-abs(@n.x1.xm1.nsg13_lv_nmos[vdss]))

* M2 saturation margin in mV
let margin_m2 = 1e3*(abs(@n.x1.xm2.nsg13_lv_nmos[vds])-abs(@n.x1.xm2.nsg13_lv_nmos[vdss]))

* M3 saturation margin in mV
let margin_m3 = 1e3*(abs(@n.x1.xm3.nsg13_lv_pmos[vds])-abs(@n.x1.xm3.nsg13_lv_pmos[vdss]))

* M4 saturation margin in mV
let margin_m4 = 1e3*(abs(@n.x1.xm4.nsg13_lv_pmos[vds])-abs(@n.x1.xm4.nsg13_lv_pmos[vdss]))

* M5 saturation margin in mV
let margin_m5 = 1e3*(abs(@n.x1.xm5.nsg13_lv_nmos[vds])-abs(@n.x1.xm5.nsg13_lv_nmos[vdss]))

let zero_line = 0*v(v_cm)

plot margin_m1 margin_m2 zero_line
plot margin_m3 margin_m4 zero_line
plot margin_m5 zero_line

* Tail current source output resistance in kOhm
let ro_m5 = 1/(abs(@n.x1.xm5.nsg13_lv_nmos[gds])*1e3)

plot ro_m5

* ========================================
* ICMR HEADROOM MEASUREMENTS
* ========================================

* Lower limit determined by M5
meas dc vcm_min WHEN margin_m5=0 RISE=1

* Upper limits determined by input pair
meas dc vcm_max_m1 WHEN margin_m1=0 FALL=1
meas dc vcm_max_m2 WHEN margin_m2=0 FALL=1

echo ===== ICMR HEADROOM RESULTS =====

print vcm_min
print vcm_max_m1
print vcm_max_m2

* Nominal tail current from the DC sweep
meas dc itail_nom FIND id_m5 AT=0.375

let itail_min = 0.9*itail_nom
let itail_max = 1.1*itail_nom

meas dc vcm_current_min WHEN id_m5=$&itail_min RISE=1
meas dc vcm_current_max WHEN id_m5=$&itail_max RISE=1

echo ===== CURRENT LIMITED ICMR =====

print itail_nom
print itail_min
print itail_max
print vcm_current_min
print vcm_current_max

write @schname\\\\.raw

.endc"}
C {devices/vsource.sym} 580 -170 0 0 {name=Vdd value=1.2}
C {devices/gnd.sym} 580 -120 0 0 {name=l3 lab=GND}
C {devices/title.sym} 220 130 0 0 {name=l5 author="(c) 2026 Hrishikesh Pangavhane, Apache-2.0 license"}
C {devices/launcher.sym} 560 0 0 0 {name=h2
descr="simulate" 
tclcommand="xschem save; xschem netlist; xschem simulate"
}
C {devices/launcher.sym} 800 0 0 0 {name=h3
descr="annotate OP" 
tclcommand="set show_hidden_texts 1; xschem annotate_op $netlist_dir/5tota_tb_icmr.raw"
}
C {devices/lab_pin.sym} 580 -220 0 0 {name=p2 sig_type=std_logic lab=v_dd}
C {devices/vsource.sym} 660 -170 0 0 {name=Vss value=0}
C {devices/gnd.sym} 660 -120 0 0 {name=l1 lab=GND}
C {devices/lab_pin.sym} 660 -220 0 0 {name=p1 sig_type=std_logic lab=v_ss}
C {devices/capa.sym} 1360 -400 0 0 {name=C1
value=2p}
C {devices/lab_wire.sym} 1360 -470 0 0 {name=p3 sig_type=std_logic lab=v_out}
C {devices/vsource.sym} 760 -380 0 0 {name=Vcm value="dc 0.375"}
C {devices/lab_wire.sym} 820 -500 0 0 {name=p4 sig_type=std_logic lab=v_cm}
C {devices/isource.sym} 670 -470 3 0 {name=I0 value="29.93u"}
C {devices/spice_probe.sym} 880 -500 0 0 {name=p5 attrs=""}
C {devices/spice_probe.sym} 1240 -470 0 0 {name=p6 attrs=""}
C {5tota.sym} 1180 -470 0 0 {name=x1}
C {devices/code_shown.sym} 1050 -20 0 0 {name=SAVE only_toplevel=true
format="tcleval( @value )"
value=".include 5tota_tb_ac.save"
"}
