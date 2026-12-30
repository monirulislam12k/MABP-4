`timescale 1ns/1ps

module register_file (
    input wire clk,
    input wire reset,

    input wire [2:0] read_addr_a,
    input wire [2:0] read_addr_b,

    input wire [2:0] write_addr,
    input wire [3:0] write_data,
    input wire write_enable,

    output wire [3:0] read_data_a,
    output wire [3:0] read_data_b
);

    reg [3:0] registers [0:7];
    integer i;

    // Synchronous reset and write
    always @(posedge clk) begin
        if (reset) begin
            for (i = 0; i < 8; i = i + 1)
                registers[i] <= 4'b0000;
        end
        else if (write_enable && write_addr != 3'b000) begin
            registers[write_addr] <= write_data;
        end
    end

    // Asynchronous read ports
    assign read_data_a =
        (read_addr_a == 3'b000) ? 4'b0000 :
        registers[read_addr_a];

    assign read_data_b =
        (read_addr_b == 3'b000) ? 4'b0000 :
        registers[read_addr_b];

endmodule
