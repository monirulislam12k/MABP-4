create_clock -name core_clock -period 20 [get_ports clk]

set_input_delay 1.0 -clock core_clock \
[get_ports {start reset a_in[*] b_in[*] alu_sel_in[*]}]

set_output_delay 1.0 -clock core_clock \
[get_ports {result_out[*] z_out c_out n_out v_out busy done}]

set_input_transition 0.1 \
[get_ports {start reset a_in[*] b_in[*] alu_sel_in[*]}]

set_load 0.05 \
[get_ports {result_out[*] z_out c_out n_out v_out busy done}]
