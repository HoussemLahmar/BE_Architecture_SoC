quit -sim

if {[file exists work] == 1} {
	file delete -force work
}
vlib work		 

project compileall

vsim -t ps -voptargs=+acc -debugDB -fsmdebug work.tb_cellule2

do wave_cellule2.do

set StdArithNoWarnings 1
set NumericStdNoWarnings 1

radix hex
log -r /*

run 2400 us