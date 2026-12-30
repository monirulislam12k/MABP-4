`timescale 1ns/1ps

module address_generation_unit (
    input wire [3:0] base_address,
    input wire [3:0] immediate,
    output wire [3:0] effective_address
);

    assign effective_address = base_address + immediate;

endmodule
