`timescale 1ns/1ps

module branch_condition_unit (
    input wire [2:0] condition,
    input wire z,
    input wire c,
    input wire n,
    input wire v,
    output reg branch_taken,
    output wire condition_valid
);

    assign condition_valid = (condition != 3'b111);

    always @(*) begin
        case (condition)
            3'b000: branch_taken = 1'b1;
            3'b001: branch_taken = z;
            3'b010: branch_taken = ~z;
            3'b011: branch_taken = c;
            3'b100: branch_taken = ~c;
            3'b101: branch_taken = n;
            3'b110: branch_taken = v;
            default: branch_taken = 1'b0;
        endcase
    end

endmodule
