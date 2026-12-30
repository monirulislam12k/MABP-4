
`timescale 1ns/1ps

module serial_alu_reset_tb;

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

        // Start first operation
        @(negedge clk);
        start = 1;

        @(negedge clk);
        start = 0;

        // Allow two processing cycles
        repeat (2) @(negedge clk);

        if (!busy) begin
            $display("FAIL: ALU was not busy before reset");
            errors = errors + 1;
        end

        // Apply reset during operation
        reset = 1;
        @(posedge clk);
        #1;

        if (busy !== 0 || done !== 0) begin
            $display("FAIL: Reset did not clear control signals");
            errors = errors + 1;
        end

        @(negedge clk);
        reset = 0;

        // Start a fresh operation: 3 + 2 = 5
        @(negedge clk);
        start = 1;

        @(negedge clk);
        start = 0;

        wait(done == 1);
        #1;

        if (result !== 4'b0101) begin
            $display("FAIL: Result after reset = %b", result);
            errors = errors + 1;
        end

        if (errors == 0)
            $display("ALL RESET CONTROL TESTS PASSED!");
        else
            $display("RESET CONTROL ERRORS: %0d", errors);

        $finish;
    end

endmodule
