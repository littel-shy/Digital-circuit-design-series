**inverter**

.inc '/home/centos/PDK/FreePDK45/ncsu_basekit/models/hspice/tran_models/models_nom/NMOS_VTL.inc'
.inc '/home/centos/PDK/FreePDK45/ncsu_basekit/models/hspice/tran_models/models_nom/PMOS_VTL.inc'
.PARAM vdd_val=1.1
.inc '/home/centos/EE213/inverter.pex.netlist'

.temp 25 
.TRAN 100e-15 10e-9 START=0.0

.probe v(OUTPUT) v(INPUT)
.measure tpHL TRIG v(INPUT) VAL='vdd_val/2' FALL=1 TARG v(OUTPUT) VAL='vdd_val/2' RISE=1
.measure tpLH TRIG v(INPUT) VAL='vdd_val/2' RISE=1 TARG v(OUTPUT) VAL='vdd_val/2' FALL=1
.measure tph PARAM='(tpHL+tpLH)/2'

.end
