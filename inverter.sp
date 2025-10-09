* SPICE NETLIST
***************************************

.SUBCKT M1_N_CDNS_759977602590
** N=1 EP=0 IP=0 FDC=0
.ENDS
***************************************
.SUBCKT M1_P_CDNS_759977602595
** N=1 EP=0 IP=0 FDC=0
.ENDS
***************************************
.SUBCKT inverter OUTPUT INPUT GND VDD
** N=4 EP=4 IP=4 FDC=2
M0 OUTPUT INPUT GND GND NMOS_VTL L=5e-08 W=4e-07 AD=4.7e-14 AS=4.6e-14 PD=1.035e-06 PS=1.03e-06 $X=13870 $Y=-10035 $D=1
M1 OUTPUT INPUT VDD VDD PMOS_VTL L=5e-08 W=4e-07 AD=5.1e-14 AS=5.3e-14 PD=1.055e-06 PS=1.065e-06 $X=13870 $Y=-8360 $D=0
.ENDS
***************************************
