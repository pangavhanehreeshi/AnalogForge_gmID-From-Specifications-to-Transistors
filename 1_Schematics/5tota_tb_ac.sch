v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 630 -220 630 -200 {
lab=GND}
N 710 -220 710 -200 {
lab=GND}
N 710 -300 710 -280 {
lab=v_ss}
N 1140 -510 1140 -300 {
lab=v_ss}
N 1410 -450 1410 -300 {
lab=v_ss}
N 1410 -550 1410 -510 {
lab=v_out}
N 1330 -550 1410 -550 {
lab=v_out}
N 1330 -550 1330 -430 {
lab=v_out}
N 1010 -430 1330 -430 {
lab=v_out}
N 1010 -520 1010 -430 {
lab=v_out}
N 1010 -520 1090 -520 {
lab=v_out}
N 810 -430 810 -300 {
lab=v_ss}
N 710 -300 810 -300 {
lab=v_ss}
N 810 -580 810 -490 {
lab=v_in}
N 810 -580 1090 -580 {
lab=v_in}
N 630 -550 630 -280 {
lab=v_dd}
N 1140 -300 1410 -300 {
lab=v_ss}
N 1530 -400 1530 -300 {lab=v_ss}
N 1410 -300 1530 -300 {lab=v_ss}
N 1530 -550 1530 -460 {lab=v_out}
N 1410 -550 1530 -550 {lab=v_out}
N 1220 -550 1330 -550 {lab=v_out}
N 1090 -580 1090 -570 {lab=v_in}
N 1090 -530 1090 -520 {lab=v_out}
N 630 -550 710 -550 {lab=v_dd}
N 630 -680 630 -550 {
lab=v_dd}
N 770 -550 1090 -550 {lab=#net1}
N 1140 -680 1140 -590 {lab=v_dd}
N 630 -680 1140 -680 {
lab=v_dd}
N 810 -300 1140 -300 {
lab=v_ss}
C {devices/code_shown.sym} 1260 -70 0 0 {name=MODEL only_toplevel=true
format="tcleval( @value )"
value=".lib cornerMOSlv.lib mos_tt
"}
C {devices/vsource.sym} 630 -250 0 0 {name=Vdd value=1.2}
C {devices/gnd.sym} 630 -200 0 0 {name=l3 lab=GND}
C {devices/title.sym} 790 80 0 0 {name=l5 author="(c) 2026 Hrishikesh PAngavhane, Apache-2.0 license"}
C {devices/launcher.sym} 790 -80 0 0 {name=h2
descr="simulate" 
tclcommand="xschem save; xschem netlist; file mkdir $netlist_dir; write_data [save_params] $netlist_dir/[file rootname [file tail [xschem get current_name]]].save; xschem simulate"
}
C {devices/launcher.sym} 1030 -80 0 0 {name=h3
descr="annotate OP" 
tclcommand="set show_hidden_texts 1; xschem annotate_op $netlist_dir/ota-5t_tb-ac.raw"
}
C {devices/lab_pin.sym} 630 -300 0 0 {name=p2 sig_type=std_logic lab=v_dd}
C {devices/vsource.sym} 710 -250 0 0 {name=Vss value=0}
C {devices/gnd.sym} 710 -200 0 0 {name=l1 lab=GND}
C {devices/lab_pin.sym} 710 -300 0 0 {name=p1 sig_type=std_logic lab=v_ss}
C {devices/capa.sym} 1410 -480 0 0 {name=C1
value=2p}
C {devices/lab_wire.sym} 1410 -550 0 0 {name=p3 sig_type=std_logic lab=v_out}
C {devices/vsource.sym} 810 -460 0 0 {name=Vin value="dc 0.375 ac 1"}
C {devices/lab_wire.sym} 870 -580 0 0 {name=p4 sig_type=std_logic lab=v_in}
C {devices/isource.sym} 740 -550 3 0 {name=I0 value="dc 29.93u ac 0 pwl(0 0 10u 0 11u 29.93u)"}
C {devices/spice_probe.sym} 930 -580 0 0 {name=p5 attrs=""}
C {devices/spice_probe.sym} 1290 -550 0 0 {name=p6 attrs=""}
C {devices/code_shown.sym} 1260 -160 0 0 {name=SAVE only_toplevel=true
format="tcleval( @value )"
value=".include @schname\\\\.save
"}
C {isource.sym} 1530 -430 2 0 {name=I1 value="dc 0 ac 0"}
C {5tota.sym} 1240 -550 0 0 {name=x1}
C {devices/code_shown.sym} 10 -1730 0 0 {name=NGSPICE only_toplevel=true 
value=".temp 27

.control
option sparse
save all

* DC operating point
op

* =========================================
* TRANSISTOR OPERATING POINT ANALYSIS
* =========================================

* M1 - NMOS input pair
echo ===== M1 NMOS =====

let id = abs(@n.x1.xm1.nsg13_lv_nmos[ids])
let gm = abs(@n.x1.xm1.nsg13_lv_nmos[gm])
let gds = abs(@n.x1.xm1.nsg13_lv_nmos[gds])
let vgs = abs(@n.x1.xm1.nsg13_lv_nmos[vgs])
let vds = abs(@n.x1.xm1.nsg13_lv_nmos[vds])
let vdss = abs(@n.x1.xm1.nsg13_lv_nmos[vdss])

let id_ua = id*1e6
let gm_us = gm*1e6
let gds_us = gds*1e6
let gm_id = gm/id
let gain_db = 20*log10(gm/gds)
let ro_kohm = 1/(gds*1e3)
let sat_margin_mv = (vds-vdss)*1e3

print id_ua gm_us gds_us
print gm_id gain_db ro_kohm
print vgs vds vdss sat_margin_mv


* M2 - NMOS input pair
echo ===== M2 NMOS =====

let id = abs(@n.x1.xm2.nsg13_lv_nmos[ids])
let gm = abs(@n.x1.xm2.nsg13_lv_nmos[gm])
let gds = abs(@n.x1.xm2.nsg13_lv_nmos[gds])
let vgs = abs(@n.x1.xm2.nsg13_lv_nmos[vgs])
let vds = abs(@n.x1.xm2.nsg13_lv_nmos[vds])
let vdss = abs(@n.x1.xm2.nsg13_lv_nmos[vdss])

let id_ua = id*1e6
let gm_us = gm*1e6
let gds_us = gds*1e6
let gm_id = gm/id
let gain_db = 20*log10(gm/gds)
let ro_kohm = 1/(gds*1e3)
let sat_margin_mv = (vds-vdss)*1e3

print id_ua gm_us gds_us
print gm_id gain_db ro_kohm
print vgs vds vdss sat_margin_mv


* M3 - Diode-connected PMOS
echo ===== M3 PMOS =====

let id = abs(@n.x1.xm3.nsg13_lv_pmos[ids])
let gm = abs(@n.x1.xm3.nsg13_lv_pmos[gm])
let gds = abs(@n.x1.xm3.nsg13_lv_pmos[gds])
let vgs = abs(@n.x1.xm3.nsg13_lv_pmos[vgs])
let vds = abs(@n.x1.xm3.nsg13_lv_pmos[vds])
let vdss = abs(@n.x1.xm3.nsg13_lv_pmos[vdss])

let id_ua = id*1e6
let gm_us = gm*1e6
let gds_us = gds*1e6
let gm_id = gm/id
let gain_db = 20*log10(gm/gds)
let ro_kohm = 1/(gds*1e3)
let sat_margin_mv = (vds-vdss)*1e3

print id_ua gm_us gds_us
print gm_id gain_db ro_kohm
print vgs vds vdss sat_margin_mv


* M4 - PMOS active load
echo ===== M4 PMOS =====

let id = abs(@n.x1.xm4.nsg13_lv_pmos[ids])
let gm = abs(@n.x1.xm4.nsg13_lv_pmos[gm])
let gds = abs(@n.x1.xm4.nsg13_lv_pmos[gds])
let vgs = abs(@n.x1.xm4.nsg13_lv_pmos[vgs])
let vds = abs(@n.x1.xm4.nsg13_lv_pmos[vds])
let vdss = abs(@n.x1.xm4.nsg13_lv_pmos[vdss])

let id_ua = id*1e6
let gm_us = gm*1e6
let gds_us = gds*1e6
let gm_id = gm/id
let gain_db = 20*log10(gm/gds)
let ro_kohm = 1/(gds*1e3)
let sat_margin_mv = (vds-vdss)*1e3

print id_ua gm_us gds_us
print gm_id gain_db ro_kohm
print vgs vds vdss sat_margin_mv


* M5 - Tail current source
echo ===== M5 NMOS TAIL =====

let id = abs(@n.x1.xm5.nsg13_lv_nmos[ids])
let gm = abs(@n.x1.xm5.nsg13_lv_nmos[gm])
let gds = abs(@n.x1.xm5.nsg13_lv_nmos[gds])
let vgs = abs(@n.x1.xm5.nsg13_lv_nmos[vgs])
let vds = abs(@n.x1.xm5.nsg13_lv_nmos[vds])
let vdss = abs(@n.x1.xm5.nsg13_lv_nmos[vdss])

let id_ua = id*1e6
let gm_us = gm*1e6
let gds_us = gds*1e6
let gm_id = gm/id
let gain_db = 20*log10(gm/gds)
let ro_kohm = 1/(gds*1e3)
let sat_margin_mv = (vds-vdss)*1e3

print id_ua gm_us gds_us
print gm_id gain_db ro_kohm
print vgs vds vdss sat_margin_mv


* M6 - Bias reference transistor
echo ===== M6 NMOS REFERENCE =====

let id = abs(@n.x1.xm6.nsg13_lv_nmos[ids])
let gm = abs(@n.x1.xm6.nsg13_lv_nmos[gm])
let gds = abs(@n.x1.xm6.nsg13_lv_nmos[gds])
let vgs = abs(@n.x1.xm6.nsg13_lv_nmos[vgs])
let vds = abs(@n.x1.xm6.nsg13_lv_nmos[vds])
let vdss = abs(@n.x1.xm6.nsg13_lv_nmos[vdss])

let id_ua = id*1e6
let gm_us = gm*1e6
let gds_us = gds*1e6
let gm_id = gm/id
let gain_db = 20*log10(gm/gds)
let ro_kohm = 1/(gds*1e3)
let sat_margin_mv = (vds-vdss)*1e3

print id_ua gm_us gds_us
print gm_id gain_db ro_kohm
print vgs vds vdss sat_margin_mv

echo ===== END OF TRANSISTOR ANALYSIS =====

write ota-5t_tb-ac.raw

print v(v_in) v(v_out)
let power_uw = -v(v_dd)*i(Vdd)*1e6
print power_uw

set appendwrite

* AC analysis
ac dec 101 10 1G
write ota-5t_tb-ac.raw

* Closed-loop transfer function
let acl = v(v_out)/v(v_in)
let gain_mag = mag(acl)
let gain_db = db(acl)
let phase_deg = 180/PI*cph(acl)

plot gain_db
plot phase_deg

* Closed-loop DC gain
meas ac dcgain FIND gain_mag AT=10

* Closed-loop bandwidth
let f3db = dcgain/sqrt(2)
meas ac fbw WHEN gain_mag=$&f3db FALL=1

* Gain error in percentage
let gainerror = (1-dcgain)*100

print dcgain
print fbw
print gainerror

.endc"}
