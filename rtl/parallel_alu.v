`timescale 1ns/1ps


module parallel_alu (
    input wire [3:0] a,
    input wire [3:0] b,
    input wire [2:0] alu_sel,

    output reg [3:0] result,
    output reg z,
    output reg c,
    output reg n,
    output reg v
);

    reg [4:0] temp;

    always @(*) begin

        result = 4'b0000;
        z = 1'b0;
        c = 1'b0;
        n = 1'b0;
        v = 1'b0;
        temp = 5'b00000;

        case (alu_sel)

            // ADD
            3'b000: begin
                temp = {1'b0, a} + {1'b0, b};
                result = temp[3:0];
                c = temp[4];
                v = (~(a[3] ^ b[3])) & (a[3] ^ result[3]);
            end

            // SUB
            3'b001: begin
                result = a - b;
                c = (a >= b);
                v = (a[3] ^ b[3]) & (a[3] ^ result[3]);
            end

            // AND
            3'b010: begin
                result = a & b;
            end

            // OR
            3'b011: begin
                result = a | b;
            end

            // XOR
            3'b100: begin
                result = a ^ b;
            end

            // NOT
            3'b101: begin
                result = ~a;
            end

            // SHIFT LEFT
            3'b110: begin
                result = {a[2:0], 1'b0};
                c = a[3];
            end

            // SHIFT RIGHT
            3'b111: begin
                result = {1'b0, a[3:1]};
                c = a[0];
            end

            default: begin
                result = 4'b0000;
            end

        endcase

        z = (result == 4'b0000);
        n = result[3];

    end

endmodule
