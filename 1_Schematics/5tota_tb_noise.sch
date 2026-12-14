v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 550 -160 550 -140 {
lab=GND}
N 630 -160 630 -140 {
lab=GND}
N 630 -240 630 -220 {
lab=v_ss}
N 1330 -390 1330 -240 {
lab=v_ss}
N 1330 -490 1330 -450 {
lab=v_out}
N 1250 -490 1330 -490 {
lab=v_out}
N 1250 -490 1250 -370 {
lab=v_out}
N 930 -370 1250 -370 {
lab=v_out}
N 930 -460 930 -370 {
lab=v_out}
N 930 -460 1000 -460 {
lab=v_out}
N 730 -370 730 -240 {
lab=v_ss}
N 630 -240 730 -240 {
lab=v_ss}
N 730 -520 730 -430 {
lab=v_in}
N 730 -520 1000 -520 {
lab=v_in}
N 550 -490 550 -220 {
lab=v_dd}
N 1050 -240 1330 -240 {
lab=v_ss}
N 1000 -520 1000 -510 {lab=v_in}
N 1000 -470 1000 -460 {lab=v_out}
N 680 -490 1000 -490 {lab=#net1}
N 550 -490 620 -490 {lab=v_dd}
N 550 -620 550 -490 {
lab=v_dd}
N 1050 -620 1050 -530 {lab=v_dd}
N 550 -620 1050 -620 {
lab=v_dd}
N 1130 -490 1250 -490 {lab=v_out}
N 730 -240 1050 -240 {
lab=v_ss}
N 1050 -450 1050 -240 {lab=v_ss}
C {devices/code_shown.sym} 30 40 0 0 {name=MODEL only_toplevel=true
format="tcleval( @value )"
value=".lib cornerMOSlv.lib mos_tt
"}
C {devices/code_shown.sym} 30 -610 0 0 {name=NGSPICE only_toplevel=true 
value=".temp 27

.control
save all

* DC operating point
op
write 5tota_tb_noise.raw
set appendwrite

* Noise analysis
unset sqrnoise
noise v(v_out) Vin dec 101 10 100MEG

* Integrated RMS noise
setplot noise2

let input_noise_uv = inoise_total*1e6
let output_noise_uv = onoise_total*1e6

echo ===== INTEGRATED NOISE =====
print input_noise_uv
print output_noise_uv

* Noise spectral density
setplot noise1

let input_noise_nv = inoise_spectrum*1e9
let output_noise_nv = onoise_spectrum*1e9

plot input_noise_nv loglog
plot output_noise_nv loglog

echo ===== INPUT REFERRED NOISE =====

echo ===== INPUT REFERRED NOISE =====

let noise_10hz = input_noise_nv[0]
let noise_100hz = input_noise_nv[101]
let noise_1khz = input_noise_nv[202]
let noise_10khz = input_noise_nv[303]
let noise_100khz = input_noise_nv[404]
let noise_1mhz = input_noise_nv[505]

print noise_10hz
print noise_100hz
print noise_1khz
print noise_10khz
print noise_100khz
print noise_1mhz

* Verify corresponding frequencies
print frequency[0]
print frequency[101]
print frequency[202]
print frequency[303]
print frequency[404]
print frequency[505]

write 5tota_tb_noise.raw

.endc"}
C {devices/vsource.sym} 550 -190 0 0 {name=Vdd value=1.2}
C {devices/gnd.sym} 550 -140 0 0 {name=l3 lab=GND}
C {devices/title.sym} 190 110 0 0 {name=l5 author="(c) 2026 Hrishikesh Pangavhane, Apache-2.0 license"}
C {devices/launcher.sym} 530 -20 0 0 {name=h2
descr="simulate" 
tclcommand="xschem save; xschem netlist; xschem simulate"
}
C {devices/lab_pin.sym} 550 -240 0 0 {name=p2 sig_type=std_logic lab=v_dd}
C {devices/vsource.sym} 630 -190 0 0 {name=Vss value=0}
C {devices/gnd.sym} 630 -140 0 0 {name=l1 lab=GND}
C {devices/lab_pin.sym} 630 -240 0 0 {name=p1 sig_type=std_logic lab=v_ss}
C {devices/capa.sym} 1330 -420 0 0 {name=C1
value=2p}
C {devices/lab_wire.sym} 1330 -490 0 0 {name=p3 sig_type=std_logic lab=v_out}
C {devices/vsource.sym} 730 -400 0 0 {name=Vin value="dc 0.375 ac 1"}
C {devices/lab_wire.sym} 790 -520 0 0 {name=p4 sig_type=std_logic lab=v_in}
C {devices/isource.sym} 650 -490 3 0 {name=I0 value="dc 29.93"}
C {devices/spice_probe.sym} 850 -520 0 0 {name=p5 attrs=""}
C {devices/spice_probe.sym} 1210 -490 0 0 {name=p6 attrs=""}
C {5tota.sym} 1150 -490 0 0 {name=x1}
