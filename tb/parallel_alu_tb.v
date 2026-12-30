
`timescale 1ns/1ps

module parallel_alu_tb;

    reg [3:0] a, b;
    reg [2:0] alu_sel;

    wire [3:0] result;
    wire z, c, n, v;

    integer op, i, j;
    integer errors;
    integer checks;

    reg [3:0] expected_result;
    reg expected_z, expected_c, expected_n, expected_v;
    reg [4:0] temp;

    parallel_alu dut (
        .a(a),
        .b(b),
        .alu_sel(alu_sel),
        .result(result),
        .z(z),
        .c(c),
        .n(n),
        .v(v)
    );

    initial begin
        errors = 0;
        checks = 0;

        for (op = 0; op < 8; op = op + 1) begin
            for (i = 0; i < 16; i = i + 1) begin
                for (j = 0; j < 16; j = j + 1) begin

                    a = i;
                    b = j;
                    alu_sel = op;

                    expected_result = 0;
                    expected_c = 0;
                    expected_v = 0;
                    temp = 0;

                    case (op)

                        0: begin
                            temp = i + j;
                            expected_result = temp[3:0];
                            expected_c = temp[4];
                            expected_v =
                                (~(i[3] ^ j[3])) &
                                (i[3] ^ expected_result[3]);
                        end

                        1: begin
                            expected_result = i - j;
                            expected_c = (i >= j);
                            expected_v =
                                (i[3] ^ j[3]) &
                                (i[3] ^ expected_result[3]);
                        end

                        2: expected_result = i & j;
                        3: expected_result = i | j;
                        4: expected_result = i ^ j;
                        5: expected_result = ~i;

                        6: begin
                            expected_result = {a[2:0], 1'b0};
                            expected_c = a[3];
                        end

                        7: begin
                            expected_result = {1'b0, a[3:1]};
                            expected_c = a[0];
                        end

                    endcase

                    expected_z = (expected_result == 0);
                    expected_n = expected_result[3];

                    #1;
                    checks = checks + 1;

                    if (
                        result !== expected_result ||
                        z !== expected_z ||
                        c !== expected_c ||
                        n !== expected_n ||
                        v !== expected_v
                    ) begin
                        errors = errors + 1;

                        if (errors <= 10) begin
                            $display(
                                "FAIL OP=%0d A=%0d B=%0d",
                                op, i, j
                            );
                            $display(
                                "Expected R=%b Z=%b C=%b N=%b V=%b",
                                expected_result,
                                expected_z,
                                expected_c,
                                expected_n,
                                expected_v
                            );
                            $display(
                                "Actual   R=%b Z=%b C=%b N=%b V=%b",
                                result, z, c, n, v
                            );
                        end
                    end

                end
            end
        end

        $display("--------------------------------");
        $display("TOTAL TESTS: %0d", checks);
        $display("TOTAL ERRORS: %0d", errors);

        if (errors == 0)
            $display("ALL ALU TESTS PASSED!");
        else
            $display("ALU TEST FAILED!");

        $finish;
    end

endmodule
