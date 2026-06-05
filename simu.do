puts "-----------------------------------Simulation script for ModelSim------------------------------------------"
vlib work
vcom -work work -93 src/signext.vhd
vcom -work work -93 simu/tb_signext.vhd

vsim work.tb_signext

view signals
add wave *
run 400 ns