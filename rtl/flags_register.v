`timescale 1ns/1ps

module flags_register (
    input wire clk,
    input wire reset,
    input wire flags_enable,

    input wire z_in,
    input wire c_in,
    input wire n_in,
    input wire v_in,

    output reg z,
    output reg c,
    output reg n,
    output reg v
);

    always @(posedge clk) begin
        if (reset) begin
            z <= 1'b0;
            c <= 1'b0;
            n <= 1'b0;
            v <= 1'b0;
        end
        else if (flags_enable) begin
            z <= z_in;
            c <= c_in;
            n <= n_in;
            v <= v_in;
        end
    end

endmodule
