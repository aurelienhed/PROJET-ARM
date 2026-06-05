puts "-----------------------------------Simulation script for UAL------------------------------------------"
vlib work
vcom -work work -93 src/ual.vhd
vcom -work work -93 simu/tb_ual.vhd

vsim work.tb_ual

view signals
add wave *
run 120 ns
