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
N 960 -440 1030 -440 {
lab=v_inn}
N 760 -350 760 -220 {
lab=v_ss}
N 660 -220 760 -220 {
lab=v_ss}
N 760 -500 760 -410 {
lab=v_inp}
N 580 -470 580 -200 {
lab=v_dd}
N 1080 -220 1360 -220 {
lab=v_ss}
N 760 -500 1030 -500 {
lab=v_inp}
N 960 -440 960 -380 {lab=v_inn}
N 1360 -470 1360 -430 {lab=v_out}
N 1030 -500 1030 -490 {lab=v_inp}
N 1030 -450 1030 -440 {lab=v_inn}
N 960 -220 1080 -220 {
lab=v_ss}
N 1080 -430 1080 -220 {lab=v_ss}
N 1160 -470 1360 -470 {lab=v_out}
N 700 -470 1030 -470 {lab=#net1}
N 580 -470 640 -470 {lab=v_dd}
N 580 -600 580 -470 {
lab=v_dd}
N 1080 -600 1080 -510 {lab=v_dd}
N 580 -600 1080 -600 {
lab=v_dd}
N 960 -320 960 -220 {lab=v_ss}
N 760 -220 960 -220 {
lab=v_ss}
C {devices/code_shown.sym} 60 60 0 0 {name=MODEL only_toplevel=true
format="tcleval( @value )"
value=".lib cornerMOSlv.lib mos_tt
"}
C {devices/code_shown.sym} 50 -1180 0 0 {name=NGSPICE only_toplevel=true 
value=".temp 27

.control
option sparse
save all

* DC operating point
op

print v(v_inp)
print v(v_inn)
print v(v_out)
print v(x1.tail)
print v(x1.net1)

let power_uw = -v(v_dd)*i(Vdd)*1e6
print power_uw

write @schname\\\\.raw
set appendwrite

* Open-loop AC analysis
ac dec 101 10 1G

* Differential transfer function
let aol = v(v_out)/(v(v_inp)-v(v_inn))
let gain_mag = mag(aol)
let gain_db = db(aol)
let phase_deg = 180/PI*cphase(aol)

* Frequency response
plot gain_db
plot phase_deg

* Low-frequency gain
meas ac dcgain FIND gain_mag AT=10
meas ac dcgain_db FIND gain_db AT=10

* Open-loop bandwidth
let f3db = dcgain/sqrt(2)
meas ac fbw WHEN gain_mag=$&f3db FALL=1

* Unity-gain frequency
meas ac ugf WHEN gain_mag=1 FALL=1

* Gain-bandwidth product
let gbw = dcgain*fbw

let fbw_khz = fbw/1e3
let ugf_mhz = ugf/1e6
let gbw_mhz = gbw/1e6

meas ac phase_ugf FIND phase_deg WHEN gain_mag=1 FALL=1

let pm_est = 180+phase_ugf
print pm_est

echo ===== OPEN LOOP RESULTS =====

print dcgain
print dcgain_db
print fbw_khz
print ugf_mhz
print gbw_mhz
print pm_est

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
tclcommand="set show_hidden_texts 1; xschem annotate_op $netlist_dir/5tota_tb_ac_ol.raw"
}
C {devices/lab_pin.sym} 580 -220 0 0 {name=p2 sig_type=std_logic lab=v_dd}
C {devices/vsource.sym} 660 -170 0 0 {name=Vss value=0}
C {devices/gnd.sym} 660 -120 0 0 {name=l1 lab=GND}
C {devices/lab_pin.sym} 660 -220 0 0 {name=p1 sig_type=std_logic lab=v_ss}
C {devices/capa.sym} 1360 -400 0 0 {name=C1
value=2p}
C {devices/lab_wire.sym} 1360 -470 0 0 {name=p3 sig_type=std_logic lab=v_out}
C {devices/vsource.sym} 760 -380 0 0 {name=v_inp value="dc 0.375 ac 0.5 0"}
C {devices/lab_wire.sym} 820 -500 0 0 {name=p4 sig_type=std_logic lab=v_inp}
C {devices/isource.sym} 670 -470 3 0 {name=I0 value="29.93u pwl(0 0 10u 0 11u 29.93u)"}
C {devices/spice_probe.sym} 880 -500 0 0 {name=p5 attrs=""}
C {devices/spice_probe.sym} 1240 -470 0 0 {name=p6 attrs=""}
C {devices/vsource.sym} 960 -350 0 0 {name=v_inn value="dc 0.375 ac 0.5 180"}
C {5tota.sym} 1180 -470 0 0 {name=x1}
C {devices/lab_wire.sym} 960 -440 0 0 {name=p7 sig_type=std_logic lab=v_inn}
C {devices/code_shown.sym} 1050 -20 0 0 {name=SAVE only_toplevel=true
format="tcleval( @value )"
value=".include 5tota_tb_ac.save"
"}
