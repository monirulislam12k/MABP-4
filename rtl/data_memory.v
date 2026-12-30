`timescale 1ns/1ps

module data_memory (
    input wire clk,
    input wire reset,
    input wire mem_write,
    input wire [3:0] address,
    input wire [3:0] write_data,
    output wire [3:0] read_data
);

    reg [3:0] memory [0:15];

    integer i;

    always @(posedge clk) begin
        if (reset) begin
            for (i = 0; i < 16; i = i + 1)
                memory[i] <= 4'b0000;
        end
        else if (mem_write) begin
            memory[address] <= write_data;
        end
    end

    assign read_data = memory[address];

endmodule
