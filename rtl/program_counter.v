`timescale 1ns/1ps

module program_counter (
    input wire clk,
    input wire reset,
    input wire advance,
    input wire branch_taken,
    input wire signed [8:0] branch_offset,

    output reg [7:0] pc
);

    always @(posedge clk) begin
        if (reset) begin
            pc <= 8'd0;
        end
        else if (advance) begin
            if (branch_taken) begin
                pc <= pc + 8'd1 + branch_offset[7:0];
            end
            else begin
                pc <= pc + 8'd1;
            end
        end
    end

endmodule
