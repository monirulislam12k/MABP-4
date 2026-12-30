`timescale 1ns/1ps

module alu_control (
    input wire [3:0] opcode,
    input wire [2:0] func,

    output reg [2:0] alu_sel,
    output reg alu_operation_valid
);

    always @(*) begin
        alu_sel = 3'b000;
        alu_operation_valid = 1'b1;

        case (opcode)

            // R-format ALU
            4'h0: begin
                alu_sel = func;
            end

            // ADDI
            4'h1: alu_sel = 3'b000;

            // ANDI
            4'h2: alu_sel = 3'b010;

            // ORI
            4'h3: alu_sel = 3'b011;

            // XORI
            4'h8: alu_sel = 3'b100;

            default: begin
                alu_sel = 3'b000;
                alu_operation_valid = 1'b0;
            end

        endcase
    end

endmodule
