`timescale 1ns/1ps

module serial_alu_shr_tb;

    reg clk = 0;
    reg reset = 0;
    reg start = 0;
    reg [2:0] alu_sel = 3'b111;
    reg [3:0] a = 0;
    reg [3:0] b = 0;

    wire [3:0] result;
    wire carry_out, zero, negative, overflow;
    wire busy, done;

    reg [3:0] expected;
    integer i;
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
        @(negedge clk);
        reset = 0;

        for (i = 0; i < 16; i = i + 1) begin
            a = i;
            b = 0;
            expected = {1'b0, a[3:1]};

            @(negedge clk);
            start = 1;

            @(negedge clk);
            start = 0;

            wait(done == 1);

            if (result !== expected ||
                carry_out !== a[0] ||
                overflow !== 1'b0 ||
                zero !== (expected == 0) ||
                negative !== expected[3]) begin

                $display("FAIL A=%b RESULT=%b EXPECTED=%b C=%b EXPECTED_C=%b",
                         a, result, expected, carry_out, a[0]);
                errors = errors + 1;
            end

            @(negedge clk);
        end

        $display("-------------------------");
        $display("TOTAL TESTS: 16");
        $display("TOTAL ERRORS: %0d", errors);

        if (errors == 0)
            $display("ALL SHR TESTS PASSED!");
        else
            $display("SHR TEST FAILED!");

        $finish;
    end

endmodule