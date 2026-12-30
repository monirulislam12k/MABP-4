`timescale 1ns/1ps

module instruction_decoder_tb;

    reg [15:0] instruction;

    wire [3:0] opcode;
    wire [2:0] rd, rs1, rs2, func;
    wire [5:0] immediate;
    wire [2:0] condition;
    wire signed [8:0] branch_offset;
    wire opcode_valid;

    integer errors = 0;

    instruction_decoder uut (
        .instruction(instruction),
        .opcode(opcode),
        .rd(rd),
        .rs1(rs1),
        .rs2(rs2),
        .func(func),
        .immediate(immediate),
        .condition(condition),
        .branch_offset(branch_offset),
        .opcode_valid(opcode_valid)
    );

    initial begin
        // R-format
        instruction = 16'b0000_101_011_110_010;
        #1;

        if (opcode !== 4'h0 ||
            rd !== 3'b101 ||
            rs1 !== 3'b011 ||
            rs2 !== 3'b110 ||
            func !== 3'b010 ||
            opcode_valid !== 1'b1) begin
            $display("FAIL: R-format");
            errors = errors + 1;
        end else $display("PASS: R-format");

        // I-format
        instruction = 16'b0001_010_011_101011;
        #1;

        if (opcode !== 4'h1 ||
            rd !== 3'b010 ||
            rs1 !== 3'b011 ||
            immediate !== 6'b101011 ||
            opcode_valid !== 1'b1) begin
            $display("FAIL: I-format");
            errors = errors + 1;
        end else $display("PASS: I-format");

        // B-format positive offset
        instruction = 16'b0111_010_000000101;
        #1;

        if (opcode !== 4'h7 ||
            condition !== 3'b010 ||
            branch_offset !== 9'sd5) begin
            $display("FAIL: Positive branch");
            errors = errors + 1;
        end else $display("PASS: Positive branch");

        // B-format negative offset (-1)
        instruction = 16'b0111_001_111111111;
        #1;

        if (branch_offset !== -9'sd1) begin
            $display("FAIL: Negative branch");
            errors = errors + 1;
        end else $display("PASS: Negative branch");

        // Last valid opcode
        instruction = 16'hB000;
        #1;

        if (opcode_valid !== 1'b1) begin
            $display("FAIL: Last valid opcode");
            errors = errors + 1;
        end else $display("PASS: Last valid opcode");

        // First reserved opcode
        instruction = 16'hC000;
        #1;

        if (opcode_valid !== 1'b0) begin
            $display("FAIL: Reserved opcode");
            errors = errors + 1;
        end else $display("PASS: Reserved opcode");

        $display("--------------------------------");

        if (errors == 0)
            $display("ALL DECODER TESTS PASSED!");
        else
            $display("DECODER TESTS FAILED: %0d errors", errors);

        $finish;
    end

endmodule
