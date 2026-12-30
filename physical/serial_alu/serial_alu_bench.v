module serial_alu_bench (
    input wire clk,
    input wire reset,
    input wire start,

    input wire [3:0] a_in,
    input wire [3:0] b_in,
    input wire [2:0] alu_sel_in,

    output wire [3:0] result_out,
    output wire z_out,
    output wire c_out,
    output wire n_out,
    output wire v_out,

    output wire busy,
    output wire done
);

    serial_alu alu (
        .clk(clk),
        .reset(reset),
        .start(start),

        .a(a_in),
        .b(b_in),
        .alu_sel(alu_sel_in),

        .result(result_out),
        .zero(z_out),
        .carry_out(c_out),
        .negative(n_out),
        .overflow(v_out),

        .busy(busy),
        .done(done)
    );

endmodule
