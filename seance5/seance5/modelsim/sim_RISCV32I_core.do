#Termine une éventuelle simulation précédente 
quit -sim

#Supprime le dossier de la librairie RISCV
if {[file exists RISCV] == 1} {
	file delete -force RISCV
}
#Recrée la librairie RISCV
vlib RISCV		 

#Supprime le dossier de la librairie work
if {[file exists work] == 1} {
	file delete -force work
}
#Recrée la librairie work
vlib work		 

#Compile tous les fixhiers du projet
project compileall

#Charge le testbench dan sle simulateur
vsim -voptargs=+acc -debugDB RISCV.RISCV32I_core