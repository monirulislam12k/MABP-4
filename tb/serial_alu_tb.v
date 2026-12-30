
`timescale 1ns/1ps

module serial_alu_tb;

    reg clk, reset, start;
reg [2:0] alu_sel;
    reg [3:0] a, b;

    wire [3:0] result;
    wire carry_out, zero, negative, overflow;
    wire busy, done;

    integer i, j, op;
    integer errors = 0;
    integer checks = 0;
    integer cycles;

    reg [4:0] expected_temp;
    reg [3:0] expected_result;
    reg expected_c, expected_z, expected_n, expected_v;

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

    task run_case;
        input [3:0] test_a;
        input [3:0] test_b;
        input test_sub;
        begin
            @(negedge clk);
            a = test_a;
            b = test_b;
            alu_sel = test_sub ? 3'b001 : 3'b000;
            start = 1'b1;

            @(negedge clk);
            start = 1'b0;

            cycles = 0;

            while (!done && cycles < 5) begin
                @(posedge clk);
                #1;
                cycles = cycles + 1;
            end

            checks = checks + 1;

            if (
                !done ||
                cycles != 4 ||
                busy ||
                result !== expected_result ||
                carry_out !== expected_c ||
                zero !== expected_z ||
                negative !== expected_n ||
                overflow !== expected_v
            ) begin
                errors = errors + 1;

                if (errors <= 10)
                    $display(
                        "FAIL A=%d B=%d SUB=%b RESULT=%b EXPECTED=%b CYCLES=%d",
                        test_a, test_b, test_sub,
                        result, expected_result, cycles
                    );
            end
        end
    endtask

    initial begin
        clk = 0;
        reset = 1;
        start = 0;
        alu_sel = 3'b000;
        a = 0;
        b = 0;

        repeat (2) @(negedge clk);
        reset = 0;

        for (op = 0; op < 2; op = op + 1) begin
            for (i = 0; i < 16; i = i + 1) begin
                for (j = 0; j < 16; j = j + 1) begin

                    if (op == 0) begin
                        expected_temp = i + j;
                        expected_result = expected_temp[3:0];
                        expected_c = expected_temp[4];
                        expected_v =
                            (~(i[3] ^ j[3])) &
                            (i[3] ^ expected_result[3]);
                    end
                    else begin
                        expected_result = i - j;
                        expected_c = (i >= j);
                        expected_v =
                            (i[3] ^ j[3]) &
                            (i[3] ^ expected_result[3]);
                    end

                    expected_z = (expected_result == 0);
                    expected_n = expected_result[3];

                    run_case(i, j, op[0]);

                end
            end
        end

        $display("--------------------------------");
        $display("TOTAL TESTS: %0d", checks);
        $display("TOTAL ERRORS: %0d", errors);

        if (errors == 0)
            $display("ALL SERIAL ALU TESTS PASSED!");
        else
            $display("SERIAL ALU TEST FAILED!");

        $finish;
    end

endmodule
