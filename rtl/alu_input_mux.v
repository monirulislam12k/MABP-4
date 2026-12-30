`timescale 1ns/1ps

module alu_input_mux (
    input wire immediate_select,

    input wire [3:0] register_data_a,
    input wire [3:0] register_data_b,
    input wire [3:0] immediate_data,

    output wire [3:0] alu_a,
    output wire [3:0] alu_b
);

    assign alu_a = register_data_a;

    assign alu_b = immediate_select
                 ? immediate_data
                 : register_data_b;

endmodule
