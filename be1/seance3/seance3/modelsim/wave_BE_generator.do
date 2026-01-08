onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -divider Inputs
add wave -noupdate /tb_be_generator/DUT/inst
add wave -noupdate /tb_be_generator/DUT/address
add wave -noupdate /tb_be_generator/DUT/funct3
add wave -noupdate -divider Outputs
add wave -noupdate -radix binary /tb_be_generator/DUT/BE
add wave -noupdate -divider Assertions
add wave -noupdate /tb_be_generator/OK
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {944 ns} 0}
quietly wave cursor active 1
configure wave -namecolwidth 261
configure wave -valuecolwidth 100
configure wave -justifyvalue left
configure wave -signalnamewidth 0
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
WaveRestoreZoom {0 ns} {735 ns}
