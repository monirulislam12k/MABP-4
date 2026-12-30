module parallel_alu_top (
    input wire clk,

    input wire [3:0] a_in,
    input wire [3:0] b_in,
    input wire [2:0] alu_sel_in,

    output reg [3:0] result_out,
    output reg z_out,
    output reg c_out,
    output reg n_out,
    output reg v_out
);

    reg [3:0] a_reg;
    reg [3:0] b_reg;
    reg [2:0] alu_sel_reg;

    wire [3:0] result;
    wire z, c, n, v;

    parallel_alu alu (
        .a(a_reg),
        .b(b_reg),
        .alu_sel(alu_sel_reg),
        .result(result),
        .z(z),
        .c(c),
        .n(n),
        .v(v)
    );

    always @(posedge clk) begin
        a_reg <= a_in;
        b_reg <= b_in;
        alu_sel_reg <= alu_sel_in;

        result_out <= result;
        z_out <= z;
        c_out <= c;
        n_out <= n;
        v_out <= v;
    end

endmodule
