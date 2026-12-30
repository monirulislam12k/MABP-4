`timescale 1ns/1ps

module alu_output_mux (
    input wire serial_mode,

    input wire [3:0] parallel_result,
    input wire parallel_z,
    input wire parallel_c,
    input wire parallel_n,
    input wire parallel_v,

    input wire [3:0] serial_result,
    input wire serial_z,
    input wire serial_c,
    input wire serial_n,
    input wire serial_v,

    output wire [3:0] result,
    output wire z,
    output wire c,
    output wire n,
    output wire v
);

    assign result = serial_mode ? serial_result : parallel_result;

    assign z = serial_mode ? serial_z : parallel_z;
    assign c = serial_mode ? serial_c : parallel_c;
    assign n = serial_mode ? serial_n : parallel_n;
    assign v = serial_mode ? serial_v : parallel_v;

endmodule
