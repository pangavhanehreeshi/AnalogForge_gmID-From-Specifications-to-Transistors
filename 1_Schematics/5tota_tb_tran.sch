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
N 1360 -470 1360 -430 {
lab=v_out}
N 1280 -470 1360 -470 {
lab=v_out}
N 1280 -470 1280 -350 {
lab=v_out}
N 960 -350 1280 -350 {
lab=v_out}
N 960 -440 960 -350 {
lab=v_out}
N 960 -440 1030 -440 {
lab=v_out}
N 760 -350 760 -220 {
lab=v_ss}
N 660 -220 760 -220 {
lab=v_ss}
N 760 -500 760 -410 {
lab=v_in}
N 760 -500 1030 -500 {
lab=v_in}
N 580 -470 580 -200 {
lab=v_dd}
N 1080 -220 1360 -220 {
lab=v_ss}
N 1030 -500 1030 -490 {lab=v_in}
N 1030 -450 1030 -440 {lab=v_out}
N 760 -220 1080 -220 {
lab=v_ss}
N 1080 -430 1080 -220 {lab=v_ss}
N 1160 -470 1280 -470 {lab=v_out}
N 1080 -600 1080 -510 {lab=v_dd}
N 580 -600 1080 -600 {
lab=v_dd}
N 580 -470 640 -470 {lab=v_dd}
N 580 -600 580 -470 {
lab=v_dd}
N 700 -470 1030 -470 {lab=#net1}
C {devices/code_shown.sym} 60 60 0 0 {name=MODEL only_toplevel=true
format="tcleval( @value )"
value=".lib cornerMOSlv.lib mos_tt
"}
C {devices/code_shown.sym} -360 -1700 0 0 {name=NGSPICE only_toplevel=true 
value="
.temp 27

.control
save all

* DC operating point
op
write @schname\\\\.raw
set appendwrite

* Transient analysis
tran 0.1n 5u 0 0.1n

* Output derivative in V/us
let slew_rate = deriv(v(v_out))/1e6

* Positive slew rate
meas tran sr_pos MAX slew_rate FROM=1u TO=1.5u

* Negative slew rate
meas tran sr_neg MIN slew_rate FROM=2u TO=2.5u

let sr_neg_mag = abs(sr_neg)

echo ===== SLEW RATE RESULTS =====
print sr_pos
print sr_neg_mag

* Waveforms
plot v(v_in) v(v_out)
plot slew_rate

* Rising edge
plot v(v_in) v(v_out) xlimit 0.99u 1.08u
plot slew_rate xlimit 0.99u 1.08u

* Falling edge
plot v(v_in) v(v_out) xlimit 1.99u 2.08u
plot slew_rate xlimit 1.99u 2.08u

* ========================================
* TRANSIENT RESPONSE CHARACTERIZATION
* ========================================

* Steady-state output voltages
meas tran vlow AVG v(v_out) FROM=0.5u TO=0.9u
meas tran vhigh AVG v(v_out) FROM=1.5u TO=1.9u

let vstep = vhigh-vlow

* Measurement thresholds
let v10 = vlow+0.1*vstep
let v90 = vlow+0.9*vstep

* Rise and fall times
meas tran trise TRIG v(v_out) VAL=$&v10 RISE=1 TARG v(v_out) VAL=$&v90 RISE=1

meas tran tfall TRIG v(v_out) VAL=$&v90 FALL=1 TARG v(v_out) VAL=$&v10 FALL=1

let rise_ns = trise*1e9
let fall_ns = tfall*1e9

* Average slew rate between 10% and 90%
let sr_avg_pos = 0.8*vstep/trise/1e6
let sr_avg_neg = 0.8*vstep/tfall/1e6

* Overshoot and undershoot
meas tran vmax MAX v(v_out) FROM=1u TO=1.9u
meas tran vmin MIN v(v_out) FROM=2u TO=2.9u

let overshoot_pct = 100*(vmax-vhigh)/vstep
let undershoot_pct = 100*(vlow-vmin)/vstep

* 1% settling error bands
let err_high = abs(v(v_out)-vhigh)
let err_low = abs(v(v_out)-vlow)
let tolerance = 0.01*vstep

* Last crossing into the settling band
meas tran tset_r WHEN err_high=$&tolerance FALL=LAST FROM=1u TO=1.9u
meas tran tset_f WHEN err_low=$&tolerance FALL=LAST FROM=2.002u TO=2.9u

let settling_rise_ns = (tset_r-1u)*1e9
let settling_fall_ns = (tset_f-2.002u)*1e9

echo ===== TRANSIENT RESULTS =====

print vlow vhigh vstep
print rise_ns fall_ns
print sr_avg_pos sr_avg_neg
print overshoot_pct undershoot_pct
print settling_rise_ns settling_fall_ns

write @schname\\\\.raw

.endc
"}
C {devices/vsource.sym} 580 -170 0 0 {name=Vdd value=1.2}
C {devices/gnd.sym} 580 -120 0 0 {name=l3 lab=GND}
C {devices/title.sym} 220 130 0 0 {name=l5 author="(c) 2026 Hrishikesh Pangavhane, Apache-2.0 license"}
C {devices/launcher.sym} 560 0 0 0 {name=h2
descr="simulate" 
tclcommand="xschem save; xschem netlist; xschem simulate"
}
C {devices/lab_pin.sym} 580 -220 0 0 {name=p2 sig_type=std_logic lab=v_dd}
C {devices/vsource.sym} 660 -170 0 0 {name=Vss value=0}
C {devices/gnd.sym} 660 -120 0 0 {name=l1 lab=GND}
C {devices/lab_pin.sym} 660 -220 0 0 {name=p1 sig_type=std_logic lab=v_ss}
C {devices/capa.sym} 1360 -400 0 0 {name=C1
value=2p}
C {devices/lab_wire.sym} 1360 -470 0 0 {name=p3 sig_type=std_logic lab=v_out}
C {devices/vsource.sym} 760 -380 0 0 {name=Vin value="dc 0.375 pulse(0.375 0.575 1u 1n 1n 1u 2u)"}
C {devices/lab_wire.sym} 820 -500 0 0 {name=p4 sig_type=std_logic lab=v_in}
C {devices/isource.sym} 670 -470 3 0 {name=I0 value="dc 29.93u"}
C {devices/spice_probe.sym} 880 -500 0 0 {name=p5 attrs=""}
C {devices/spice_probe.sym} 1240 -470 0 0 {name=p6 attrs=""}
C {5tota.sym} 1180 -470 0 0 {name=x1}
