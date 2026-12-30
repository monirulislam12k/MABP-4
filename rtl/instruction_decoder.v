`timescale 1ns/1ps

module instruction_decoder (
    input wire [15:0] instruction,

    output wire [3:0] opcode,
    output wire [2:0] rd,
    output wire [2:0] rs1,
    output wire [2:0] rs2,
    output wire [2:0] func,
    output wire [5:0] immediate,
    output wire [2:0] condition,
    output wire signed [8:0] branch_offset,
    output wire opcode_valid
);

    // Common instruction fields
    assign opcode = instruction[15:12];
    assign rd     = instruction[11:9];
    assign rs1    = instruction[8:6];
    assign rs2    = instruction[5:3];
    assign func   = instruction[2:0];

    // I-format field
    assign immediate = instruction[5:0];

    // B-format fields
    assign condition     = instruction[11:9];
    assign branch_offset = instruction[8:0];

    // Opcodes 0x0 through 0xB are currently assigned
    assign opcode_valid = (opcode <= 4'hB);

endmodule
