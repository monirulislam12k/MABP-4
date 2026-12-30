
`timescale 1ns/1ps

module serial_alu_done_tb;

    reg clk = 0;
    reg reset = 0;
    reg start = 0;
    reg [2:0] alu_sel = 3'b000;
    reg [3:0] a = 4'b0011;
    reg [3:0] b = 4'b0010;

    wire [3:0] result;
    wire carry_out, zero, negative, overflow;
    wire busy, done;

    integer errors = 0;

    serial_alu dut (
        .clk(clk),
        .reset(reset),
        .start(start),
        .alu_sel(alu_sel),
        .a(a),
        .b(b),
        .result(result),
        .carry_out(carry_out),
        .zero(zero),
        .negative(negative),
        .overflow(overflow),
        .busy(busy),
        .done(done)
    );

    always #5 clk = ~clk;

    initial begin
        reset = 1;
        repeat (2) @(negedge clk);
        reset = 0;

        @(negedge clk);
        start = 1;

        @(negedge clk);
        start = 0;

        wait(done == 1);
        #1;

        if (done !== 1'b1) begin
            $display("FAIL: DONE did not assert");
            errors = errors + 1;
        end

        @(posedge clk);
        #1;

        if (done !== 1'b0) begin
            $display("FAIL: DONE remained HIGH");
            errors = errors + 1;
        end

        if (errors == 0)
            $display("ALL DONE PULSE TESTS PASSED!");
        else
            $display("DONE PULSE ERRORS: %0d", errors);

        $finish;
    end

endmodule
