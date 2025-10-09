** Generated for: hspiceD
** Generated on: Oct  7 12:32:24 2025
** Design library name: EE213_45nm_lab1
** Design cell name: inverter_testbench
** Design view name: schematic



.TEMP 25.0
.OPTION
+    ARTIST=2
+    INGOLD=2
+    PARHIER=LOCAL
+    PSF=2

 File: inverter.pex.netlist
* Created: Tue Oct  7 16:55:07 2025
* Program "Calibre xRC"
* Version "v2016.4_38.25"
* 
.subckt inverter  OUTPUT INPUT GND VDD
* 
MM1 OUTPUT INPUT GND GND NMOS_VTL L=5e-08 W=4e-07 AD=4.7e-14 AS=4.6e-14
+ PD=1.035e-06 PS=1.03e-06
MM0 OUTPUT INPUT VDD VDD PMOS_VTL L=5e-08 W=4e-07 AD=5.1e-14 AS=5.3e-14
+ PD=1.055e-06 PS=1.065e-06
c_4 OUTPUT 0 0.0762533f
c_8 INPUT 0 0.116338f
c_11 GND 0 0.0635136f
c_14 VDD 0 0.0654061f
*
.include "inverter.pex.netlist.INVERTER.pxi"
*
.ends
*
*
** End of subcircuit definition.

** Library name: EE213_45nm_lab1
** Cell name: inverter_testbench
** View name: schematic
xi3 gnd input output vdd inverter
c0 output 0 10e-15
v0 vdd 0 DC=vdd_val
v1 gnd 0 DC=0
v2 input 0 PULSE 0 vdd_val 0 10e-12 10e-12 1e-9 2e-9

