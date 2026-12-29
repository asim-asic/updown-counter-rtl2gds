###############################################################################
# Created by write_sdc
###############################################################################
current_design counter
###############################################################################
# Timing Constraints
###############################################################################
create_clock -name clk -period 10.0000 [get_ports {clk}]
set_clock_uncertainty 0.2500 clk
set_propagated_clock [get_clocks {clk}]
set_input_delay 2.0000 -clock [get_clocks {clk}] -add_delay [get_ports {en}]
set_input_delay 2.0000 -clock [get_clocks {clk}] -add_delay [get_ports {rst_n}]
set_input_delay 2.0000 -clock [get_clocks {clk}] -add_delay [get_ports {up}]
set_output_delay 2.0000 -clock [get_clocks {clk}] -add_delay [get_ports {count[0]}]
set_output_delay 2.0000 -clock [get_clocks {clk}] -add_delay [get_ports {count[1]}]
set_output_delay 2.0000 -clock [get_clocks {clk}] -add_delay [get_ports {count[2]}]
set_output_delay 2.0000 -clock [get_clocks {clk}] -add_delay [get_ports {count[3]}]
set_output_delay 2.0000 -clock [get_clocks {clk}] -add_delay [get_ports {count[4]}]
set_output_delay 2.0000 -clock [get_clocks {clk}] -add_delay [get_ports {count[5]}]
set_output_delay 2.0000 -clock [get_clocks {clk}] -add_delay [get_ports {count[6]}]
set_output_delay 2.0000 -clock [get_clocks {clk}] -add_delay [get_ports {count[7]}]
set_output_delay 2.0000 -clock [get_clocks {clk}] -add_delay [get_ports {wrap}]
###############################################################################
# Environment
###############################################################################
set_load -pin_load 0.0300 [get_ports {wrap}]
set_load -pin_load 0.0300 [get_ports {count[7]}]
set_load -pin_load 0.0300 [get_ports {count[6]}]
set_load -pin_load 0.0300 [get_ports {count[5]}]
set_load -pin_load 0.0300 [get_ports {count[4]}]
set_load -pin_load 0.0300 [get_ports {count[3]}]
set_load -pin_load 0.0300 [get_ports {count[2]}]
set_load -pin_load 0.0300 [get_ports {count[1]}]
set_load -pin_load 0.0300 [get_ports {count[0]}]
set_driving_cell -lib_cell sky130_fd_sc_hd__buf_2 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {en}]
set_driving_cell -lib_cell sky130_fd_sc_hd__buf_2 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {rst_n}]
set_driving_cell -lib_cell sky130_fd_sc_hd__buf_2 -pin {X} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {up}]
###############################################################################
# Design Rules
###############################################################################
