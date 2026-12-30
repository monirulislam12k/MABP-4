create_clock -name core_clock -period 20 [get_ports clk]

set_input_delay 1.0 -clock core_clock \
[get_ports reset]

set_output_delay 1.0 -clock core_clock \
[get_ports {halted pc[*] serial_mode}]

set_input_transition 0.1 \
[get_ports reset]

set_load 0.05 \
[get_ports {halted pc[*] serial_mode}]
