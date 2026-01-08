onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /tb_cellule2/DUT/reset
add wave -noupdate /tb_cellule2/DUT/clk
add wave -noupdate /tb_cellule2/DUT/enable_in
add wave -noupdate /tb_cellule2/DUT/enable
add wave -noupdate /tb_cellule2/DUT/enable_out
add wave -noupdate /tb_cellule2/DUT/gamma
add wave -noupdate -format Analog-Step -height 74 -max 254.99999999999997 -radix unsigned /tb_cellule2/DUT/x
add wave -noupdate -radix unsigned /tb_cellule2/DUT/x
add wave -noupdate -format Analog-Step -height 74 -max 254.99999999999997 -radix unsigned /tb_cellule2/DUT/y
add wave -noupdate -radix unsigned /tb_cellule2/DUT/y
add wave -noupdate -divider Internals
add wave -noupdate -format Analog-Step -height 74 -max 254.99999999999997 -radix unsigned /tb_cellule2/DUT/yx
add wave -noupdate -radix unsigned /tb_cellule2/DUT/yx
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {20000000 ps} 0}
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
WaveRestoreZoom {17539062 ps} {22460938 ps}
