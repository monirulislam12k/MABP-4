
`timescale 1ns/1ps

module serial_alu_xor_tb;

    reg clk = 0;
    reg reset = 1;
    reg start = 0;
    reg [2:0] alu_sel = 3'b100;
    reg [3:0] a = 0;
    reg [3:0] b = 0;
    reg [3:0] expected;

    wire [3:0] result;
    wire carry_out, zero, negative, overflow;
    wire busy, done;

    integer i, j;
    integer errors = 0;
    integer tests = 0;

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

        repeat (2) @(negedge clk);
        reset = 0;

        for (i = 0; i < 16; i = i + 1) begin
            for (j = 0; j < 16; j = j + 1) begin

                @(negedge clk);
                a = i;
                b = j;
                alu_sel = 3'b100;
                start = 1;

                @(negedge clk);
                start = 0;

                wait(done == 1);

                #1;
                expected = a ^ b;
                tests = tests + 1;

                if (result !== expected ||
                    carry_out !== 1'b0 ||
                    overflow !== 1'b0 ||
                    zero !== (expected == 4'b0000) ||
                    negative !== expected[3]) begin

                    errors = errors + 1;

                    $display(
                        "FAIL A=%b B=%b RESULT=%b EXPECTED=%b",
                        a, b, result, expected
                    );

                    $display(
                        "FLAGS: C=%b Z=%b N=%b V=%b",
                        carry_out, zero, negative, overflow
                    );
                end

                @(negedge clk);
            end
        end

        $display("--------------------------------");
        $display("TOTAL TESTS: %0d", tests);
        $display("TOTAL ERRORS: %0d", errors);

        if (errors == 0)
            $display("ALL SERIAL XOR TESTS PASSED!");
        else
            $display("SERIAL XOR TESTS FAILED!");

        $finish;
    end

endmodule
