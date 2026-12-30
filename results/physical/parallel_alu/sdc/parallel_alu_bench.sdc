###############################################################################
# Created by write_sdc
###############################################################################
current_design parallel_alu_bench
###############################################################################
# Timing Constraints
###############################################################################
create_clock -name core_clock -period 20.0000 [get_ports {clk}]
set_propagated_clock [get_clocks {core_clock}]
set_input_delay 1.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {a_in[0]}]
set_input_delay 1.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {a_in[1]}]
set_input_delay 1.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {a_in[2]}]
set_input_delay 1.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {a_in[3]}]
set_input_delay 1.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {alu_sel_in[0]}]
set_input_delay 1.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {alu_sel_in[1]}]
set_input_delay 1.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {alu_sel_in[2]}]
set_input_delay 1.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {b_in[0]}]
set_input_delay 1.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {b_in[1]}]
set_input_delay 1.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {b_in[2]}]
set_input_delay 1.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {b_in[3]}]
set_input_delay 1.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {reset}]
set_input_delay 1.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {start}]
set_output_delay 1.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {busy}]
set_output_delay 1.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {c_out}]
set_output_delay 1.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {done}]
set_output_delay 1.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {n_out}]
set_output_delay 1.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {result_out[0]}]
set_output_delay 1.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {result_out[1]}]
set_output_delay 1.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {result_out[2]}]
set_output_delay 1.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {result_out[3]}]
set_output_delay 1.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {v_out}]
set_output_delay 1.0000 -clock [get_clocks {core_clock}] -add_delay [get_ports {z_out}]
###############################################################################
# Environment
###############################################################################
set_load -pin_load 0.0500 [get_ports {busy}]
set_load -pin_load 0.0500 [get_ports {c_out}]
set_load -pin_load 0.0500 [get_ports {done}]
set_load -pin_load 0.0500 [get_ports {n_out}]
set_load -pin_load 0.0500 [get_ports {v_out}]
set_load -pin_load 0.0500 [get_ports {z_out}]
set_load -pin_load 0.0500 [get_ports {result_out[3]}]
set_load -pin_load 0.0500 [get_ports {result_out[2]}]
set_load -pin_load 0.0500 [get_ports {result_out[1]}]
set_load -pin_load 0.0500 [get_ports {result_out[0]}]
set_input_transition 0.1000 [get_ports {reset}]
set_input_transition 0.1000 [get_ports {start}]
set_input_transition 0.1000 [get_ports {a_in[3]}]
set_input_transition 0.1000 [get_ports {a_in[2]}]
set_input_transition 0.1000 [get_ports {a_in[1]}]
set_input_transition 0.1000 [get_ports {a_in[0]}]
set_input_transition 0.1000 [get_ports {alu_sel_in[2]}]
set_input_transition 0.1000 [get_ports {alu_sel_in[1]}]
set_input_transition 0.1000 [get_ports {alu_sel_in[0]}]
set_input_transition 0.1000 [get_ports {b_in[3]}]
set_input_transition 0.1000 [get_ports {b_in[2]}]
set_input_transition 0.1000 [get_ports {b_in[1]}]
set_input_transition 0.1000 [get_ports {b_in[0]}]
###############################################################################
# Design Rules
###############################################################################
