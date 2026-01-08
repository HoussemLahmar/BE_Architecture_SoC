#Termine une éventuelle simulation précédente 
quit -sim

#Supprime le dossier de la librairie RISCV
if {[file exists RISCV] == 1} {
	file delete -force RISCV
}
#Recrée la librairie RISCV
vlib RISCV		 

#Supprime le dossier de la librairie SOC
if {[file exists SOC] == 1} {
	file delete -force SOC
}
#Recrée la librairie SOC
vlib SOC		 

#Supprime le dossier de la librairie work
if {[file exists work] == 1} {
	file delete -force work
}
#Recrée la librairie work
vlib work		 

#Compile tous les fixhiers du projet
project compileall

#Charge le testbench dan sle simulateur
vsim -voptargs=+acc -debugDB soc.tb_soc1

#Enregistre TOUS les signaux du système (même ceux non affichés actuellement)
log -r /*

#Mets en forme les chronogrammes
do wave_soc1.do

#Simule pour une certaine durée
run 1000 ns