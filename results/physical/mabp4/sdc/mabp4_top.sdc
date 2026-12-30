###############################################################################
# Created by write_sdc
###############################################################################
current_design mabp4_top
###############################################################################
# Timing Constraints
###############################################################################
create_clock -name core_clock -period 20.0000 [get_ports {clk}]
set_propagated_clock [get_clocks {core_clock}]
set_input_delay 1.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {reset}]
set_output_delay 1.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {halted}]
set_output_delay 1.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {pc[0]}]
set_output_delay 1.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {pc[1]}]
set_output_delay 1.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {pc[2]}]
set_output_delay 1.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {pc[3]}]
set_output_delay 1.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {pc[4]}]
set_output_delay 1.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {pc[5]}]
set_output_delay 1.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {pc[6]}]
set_output_delay 1.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {pc[7]}]
set_output_delay 1.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {serial_mode}]
###############################################################################
# Environment
###############################################################################
set_load -pin_load 0.0500 [get_ports {halted}]
set_load -pin_load 0.0500 [get_ports {serial_mode}]
set_load -pin_load 0.0500 [get_ports {pc[7]}]
set_load -pin_load 0.0500 [get_ports {pc[6]}]
set_load -pin_load 0.0500 [get_ports {pc[5]}]
set_load -pin_load 0.0500 [get_ports {pc[4]}]
set_load -pin_load 0.0500 [get_ports {pc[3]}]
set_load -pin_load 0.0500 [get_ports {pc[2]}]
set_load -pin_load 0.0500 [get_ports {pc[1]}]
set_load -pin_load 0.0500 [get_ports {pc[0]}]
set_input_transition 0.1000 [get_ports {reset}]
###############################################################################
# Design Rules
###############################################################################
