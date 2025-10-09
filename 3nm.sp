**inverter**

.lib '/home/centos/FreePDK3/main/hspice/models/fet.mod' nfet_typ
.lib '/home/centos/FreePDK3/main/hspice/models/fet.mod' pfet_typ

.PARAM vdd_val=1.1

.inc '/home/centos/EE213_lab1/inv_3nm.ckt'

.temp 25 
.TRAN 100e-15 10e-9 START=0.0
.probe v(OUTPUT) v(INPUT)
.measure tpHL TRIG v(INPUT) VAL='vdd_val/2' FALL=1 TARG v(OUTPUT) VAL='vdd_val/2' RISE=1
.measure tpLH TRIG v(INPUT) VAL='vdd_val/2' RISE=1 TARG v(OUTPUT) VAL='vdd_val/2' FALL=1
.measure tph PARAM='(tpHL+tpLH)/2'

.end
