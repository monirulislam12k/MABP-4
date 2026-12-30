module parallel_alu_bench (
    input wire clk,
    input wire reset,
    input wire start,

    input wire [3:0] a_in,
    input wire [3:0] b_in,
    input wire [2:0] alu_sel_in,

    output reg [3:0] result_out,
    output reg z_out,
    output reg c_out,
    output reg n_out,
    output reg v_out,

    output reg busy,
    output reg done
);

    reg [3:0] a_reg;
    reg [3:0] b_reg;
    reg [2:0] alu_sel_reg;

    wire [3:0] alu_result;
    wire alu_z, alu_c, alu_n, alu_v;

    parallel_alu alu (
        .a(a_reg),
        .b(b_reg),
        .alu_sel(alu_sel_reg),
        .result(alu_result),
        .z(alu_z),
        .c(alu_c),
        .n(alu_n),
        .v(alu_v)
    );

    always @(posedge clk) begin
        if (reset) begin
            a_reg <= 4'b0000;
            b_reg <= 4'b0000;
            alu_sel_reg <= 3'b000;

            result_out <= 4'b0000;
            z_out <= 1'b0;
            c_out <= 1'b0;
            n_out <= 1'b0;
            v_out <= 1'b0;

            busy <= 1'b0;
            done <= 1'b0;
        end
        else begin
            done <= 1'b0;

            if (start && !busy) begin
                a_reg <= a_in;
                b_reg <= b_in;
                alu_sel_reg <= alu_sel_in;

                busy <= 1'b1;
            end
            else if (busy) begin
                result_out <= alu_result;
                z_out <= alu_z;
                c_out <= alu_c;
                n_out <= alu_n;
                v_out <= alu_v;

                busy <= 1'b0;
                done <= 1'b1;
            end
        end
    end

endmodule
