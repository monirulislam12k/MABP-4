`timescale 1ns/1ps

module branch_condition_unit_tb;

    reg [2:0] condition;
    reg z, c, n, v;

    wire branch_taken;
    wire condition_valid;

    integer i, j;
    integer errors = 0;
    reg expected;

    branch_condition_unit uut (
        .condition(condition),
        .z(z),
        .c(c),
        .n(n),
        .v(v),
        .branch_taken(branch_taken),
        .condition_valid(condition_valid)
    );

    initial begin
        for (i = 0; i < 8; i = i + 1) begin
            condition = i;

            for (j = 0; j < 16; j = j + 1) begin
                {z, c, n, v} = j;
                #1;

                case (condition)
                    3'b000: expected = 1'b1;
                    3'b001: expected = z;
                    3'b010: expected = ~z;
                    3'b011: expected = c;
                    3'b100: expected = ~c;
                    3'b101: expected = n;
                    3'b110: expected = v;
                    default: expected = 1'b0;
                endcase

                if (branch_taken !== expected)
                    errors = errors + 1;

                if (condition_valid !== (condition != 3'b111))
                    errors = errors + 1;
            end
        end

        $display("------------------------------");
        $display("TOTAL TESTS: 128");
        $display("TOTAL ERRORS: %0d", errors);

        if (errors == 0)
            $display("ALL BCU TESTS PASSED!");
        else
            $display("BCU TESTS FAILED!");

        $finish;
    end

endmodule
