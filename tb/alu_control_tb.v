`timescale 1ns/1ps

module alu_control_tb;

    reg [3:0] opcode;
    reg [2:0] func;

    wire [2:0] alu_sel;
    wire alu_operation_valid;

    integer errors = 0;

    alu_control uut (
        .opcode(opcode),
        .func(func),
        .alu_sel(alu_sel),
        .alu_operation_valid(alu_operation_valid)
    );

    task check;
        input [2:0] expected_sel;
        input expected_valid;
        input [8*40-1:0] test_name;
        begin
            #1;
            if (alu_sel === expected_sel &&
                alu_operation_valid === expected_valid)
                $display("PASS: %0s", test_name);
            else begin
                $display("FAIL: %0s", test_name);
                $display("  Expected sel=%b valid=%b",
                         expected_sel, expected_valid);
                $display("  Actual   sel=%b valid=%b",
                         alu_sel, alu_operation_valid);
                errors = errors + 1;
            end
        end
    endtask

    initial begin

        // R-format: all 8 functions
        opcode = 4'h0;

        func = 3'b000;
        check(3'b000, 1'b1, "R-format ADD");

        func = 3'b001;
        check(3'b001, 1'b1, "R-format SUB");

        func = 3'b010;
        check(3'b010, 1'b1, "R-format AND");

        func = 3'b011;
        check(3'b011, 1'b1, "R-format OR");

        func = 3'b100;
        check(3'b100, 1'b1, "R-format XOR");

        func = 3'b101;
        check(3'b101, 1'b1, "R-format NOT");

        func = 3'b110;
        check(3'b110, 1'b1, "R-format SHL");

        func = 3'b111;
        check(3'b111, 1'b1, "R-format SHR");

        // I-format
        opcode = 4'h1;
        check(3'b000, 1'b1, "ADDI");

        opcode = 4'h2;
        check(3'b010, 1'b1, "ANDI");

        opcode = 4'h3;
        check(3'b011, 1'b1, "ORI");

        opcode = 4'h8;
        check(3'b100, 1'b1, "XORI");

        // Unsupported opcode
        opcode = 4'hC;
        check(3'b000, 1'b0, "Unsupported opcode");

        $display("------------------------------");
        $display("TOTAL TESTS: 13");
        $display("TOTAL ERRORS: %0d", errors);

        if (errors == 0)
            $display("ALL ALU CONTROL TESTS PASSED!");
        else
            $display("ALU CONTROL TESTS FAILED!");

        $finish;
    end

endmodule
