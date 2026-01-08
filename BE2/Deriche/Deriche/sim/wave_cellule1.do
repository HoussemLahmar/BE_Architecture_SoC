onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /tb_cellule1/DUT/reset
add wave -noupdate /tb_cellule1/DUT/clk
add wave -noupdate /tb_cellule1/DUT/enable_in
add wave -noupdate /tb_cellule1/DUT/enable_out
add wave -noupdate /tb_cellule1/DUT/gamma
add wave -noupdate -format Analog-Step -height 74 -max 254.99999999999997 -radix unsigned /tb_cellule1/DUT/x
add wave -noupdate -radix unsigned /tb_cellule1/DUT/x
add wave -noupdate -radix ufixed /tb_cellule1/DUT/x_fxd
add wave -noupdate -format Analog-Step -height 74 -max 254.99999999999997 -radix unsigned /tb_cellule1/DUT/y
add wave -noupdate -radix unsigned /tb_cellule1/DUT/y
add wave -noupdate -radix ufixed /tb_cellule1/DUT/y_fxd
add wave -noupdate -divider Internals
add wave -noupdate -radix ufixed /tb_cellule1/DUT/A0
add wave -noupdate -radix ufixed /tb_cellule1/DUT/A1
add wave -noupdate -radix ufixed /tb_cellule1/DUT/A2
add wave -noupdate -radix ufixed /tb_cellule1/DUT/A3
add wave -noupdate -radix ufixed /tb_cellule1/DUT/B0
add wave -noupdate -radix ufixed /tb_cellule1/DUT/B1
add wave -noupdate -radix ufixed /tb_cellule1/DUT/B2
add wave -noupdate -radix ufixed /tb_cellule1/DUT/B3
add wave -noupdate -radix ufixed /tb_cellule1/DUT/C0
add wave -noupdate -radix ufixed /tb_cellule1/DUT/C1
add wave -noupdate -radix ufixed /tb_cellule1/DUT/D0
add wave -noupdate -radix ufixed /tb_cellule1/DUT/D1
add wave -noupdate -radix ufixed /tb_cellule1/DUT/E0
add wave -noupdate -radix ufixed /tb_cellule1/DUT/F0
add wave -noupdate -radix ufixed /tb_cellule1/DUT/G0
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {2200500000 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 150
configure wave -valuecolwidth 100
configure wave -justifyvalue left
configure wave -signalnamewidth 1
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ns
update
WaveRestoreZoom {2181052905 ps} {2220427905 ps}
