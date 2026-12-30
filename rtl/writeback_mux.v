`timescale 1ns/1ps

module writeback_mux (
    input wire [1:0] wb_select,
    input wire [3:0] alu_result,
    input wire [3:0] memory_data,
    input wire [3:0] immediate_data,
    output reg [3:0] write_data
);

    always @(*) begin
        case (wb_select)
            2'b00: write_data = alu_result;
            2'b01: write_data = memory_data;
            2'b10: write_data = immediate_data;
            default: write_data = 4'b0000;
        endcase
    end

endmodule
