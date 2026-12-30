`timescale 1ns/1ps


module serial_alu (
    input wire clk,
    input wire reset,
    input wire start,
    input wire [2:0] alu_sel,
    input wire [3:0] a,
    input wire [3:0] b,

    output reg [3:0] result,
    output reg carry_out,
    output reg zero,
    output reg negative,
    output reg overflow,
    output reg busy,
    output reg done
);

    reg [3:0] a_shift;
    reg [3:0] b_shift;
    reg [2:0] result_reg;

    reg carry_reg;
    reg [1:0] bit_count;

    reg sign_a;
    reg sign_b;

    reg [2:0] alu_sel_reg;

    reg bit_a;
    reg bit_b;
    reg sum_bit;
    reg next_carry;
    reg operation_bit;

    reg previous_bit;
    reg shift_carry;

    // Combinational logic
    always @(*) begin

        bit_a = a_shift[0];

        // SUB uses two's complement
        bit_b = b_shift[0] ^
                (alu_sel_reg == 3'b001);

        sum_bit = bit_a ^ bit_b ^ carry_reg;

        next_carry =
            (bit_a & bit_b) |
            (bit_a & carry_reg) |
            (bit_b & carry_reg);

        case (alu_sel_reg)

            3'b010: operation_bit = bit_a & b_shift[0];
            3'b011: operation_bit = bit_a | b_shift[0];
            3'b100: operation_bit = bit_a ^ b_shift[0];
            3'b101: operation_bit = ~bit_a;

            3'b110:
                operation_bit =
                    (bit_count == 2'b00) ?
                    1'b0 : previous_bit;

            3'b111: operation_bit = a_shift[1];

            default: operation_bit = 1'b0;

        endcase
    end

    // Sequential logic
    always @(posedge clk) begin

        if (reset) begin

            result <= 4'b0000;
            result_reg <= 3'b000;

            a_shift <= 4'b0000;
            b_shift <= 4'b0000;

            carry_reg <= 1'b0;
            carry_out <= 1'b0;

            bit_count <= 2'b00;

            sign_a <= 1'b0;
            sign_b <= 1'b0;

            alu_sel_reg <= 3'b000;

            previous_bit <= 1'b0;
            shift_carry <= 1'b0;

            zero <= 1'b0;
            negative <= 1'b0;
            overflow <= 1'b0;

            busy <= 1'b0;
            done <= 1'b0;

        end

        else begin

            done <= 1'b0;

            // Start operation
            if (start && !busy) begin

                a_shift <= a;
                b_shift <= b;

                result_reg <= 3'b000;

                carry_reg <=
                    (alu_sel == 3'b001) ? 1'b1 : 1'b0;

                shift_carry <= a[0];
                previous_bit <= 1'b0;

                bit_count <= 2'b00;

                sign_a <= a[3];
                sign_b <= b[3];

                alu_sel_reg <= alu_sel;

                busy <= 1'b1;

            end

            // Process one bit per clock cycle
            else if (busy) begin

             // Store only the lower three output bits.
// The final bit is written directly to the output.
if (bit_count != 2'b11) begin
    if (alu_sel_reg >= 3'b010) begin
        result_reg[bit_count] <= operation_bit;
    end
    else begin
        result_reg[bit_count] <= sum_bit;
    end
end

                // Save previous input bit for SHL
                previous_bit <= a_shift[0];

                // Shift operands
                a_shift <= {1'b0, a_shift[3:1]};
                b_shift <= {1'b0, b_shift[3:1]};

                carry_reg <= next_carry;

                // Final bit
                if (bit_count == 2'b11) begin

                    // SHL
                    if (alu_sel_reg == 3'b110) begin

                        result <= {operation_bit, result_reg[2:0]};
                        carry_out <= a_shift[0];

                        zero <=
                            ({operation_bit, result_reg[2:0]} == 4'b0000);

                        negative <= operation_bit;
                        overflow <= 1'b0;

                    end

                    // SHR
                    else if (alu_sel_reg == 3'b111) begin

                        result <= {operation_bit, result_reg[2:0]};
                        carry_out <= shift_carry;

                        zero <=
                            ({operation_bit, result_reg[2:0]} == 4'b0000);

                        negative <= operation_bit;
                        overflow <= 1'b0;

                    end

                    // Logical operations
                    else if (
                        alu_sel_reg == 3'b010 ||
                        alu_sel_reg == 3'b011 ||
                        alu_sel_reg == 3'b100 ||
                        alu_sel_reg == 3'b101
                    ) begin

                        result <= {operation_bit, result_reg[2:0]};
                        carry_out <= 1'b0;

                        zero <=
                            ({operation_bit, result_reg[2:0]} == 4'b0000);

                        negative <= operation_bit;
                        overflow <= 1'b0;

                    end

                    // ADD / SUB
                    else begin

                        result <= {sum_bit, result_reg[2:0]};
                        carry_out <= next_carry;

                        zero <=
                            ({sum_bit, result_reg[2:0]} == 4'b0000);

                        negative <= sum_bit;

                        if (alu_sel_reg == 3'b001) begin

                            overflow <=
                                (sign_a ^ sign_b) &
                                (sign_a ^ sum_bit);

                        end
                        else begin

                            overflow <=
                                (~(sign_a ^ sign_b)) &
                                (sign_a ^ sum_bit);

                        end

                    end

                    busy <= 1'b0;
                    done <= 1'b1;

                end

                else begin

                    bit_count <= bit_count + 1'b1;

                end

            end

        end

    end

endmodule
