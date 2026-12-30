
`timescale 1ns/1ps

module serial_alu_busy_tb;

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

        // Start first operation: 3 + 2 = 5
        @(negedge clk);
        start = 1;

        @(negedge clk);
        start = 0;

        // Wait until processing begins
        @(posedge clk);
        #1;

        if (!busy) begin
            $display("FAIL: Busy did not become HIGH");
            errors = errors + 1;
        end

        // Attempt another operation while busy
        @(negedge clk);
        a = 4'b1001;
        b = 4'b0111;
        alu_sel = 3'b000;
        start = 1;

        @(negedge clk);
        start = 0;

        // Wait for first operation to finish
        wait(done == 1);
        #1;

        if (result !== 4'b0101) begin
            $display("FAIL: First result changed: %b", result);
            errors = errors + 1;
        end

        if (errors == 0)
            $display("ALL BUSY CONTROL TESTS PASSED!");
        else
            $display("BUSY CONTROL ERRORS: %0d", errors);

        $finish;
    end

endmodule
