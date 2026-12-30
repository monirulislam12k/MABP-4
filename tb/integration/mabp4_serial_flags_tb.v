`timescale 1ns/1ps

module mabp4_serial_flags_tb;

    reg clk;
    reg reset;

    wire halted;
    wire [7:0] pc;
    wire serial_mode;

    integer errors;
    integer passed;

    mabp4_top dut (
        .clk(clk),
        .reset(reset),
        .halted(halted),
        .pc(pc),
        .serial_mode(serial_mode)
    );

    always #5 clk = ~clk;

    task run_case;
        input [15:0] instruction_code;
        input [3:0] operand_a;
        input [3:0] operand_b;
        input [3:0] expected_result;
        input expected_z;
        input expected_c;
        input expected_n;
        input expected_v;
        input [127:0] name;

        integer timeout;
        begin
            reset = 1'b1;

            repeat (2) @(posedge clk);
            #1;

            dut.imem.memory[0] = {4'h4, 3'd1, 3'b000, 2'b00, operand_a};
            dut.imem.memory[1] = {4'h4, 3'd2, 3'b000, 2'b00, operand_b};
            dut.imem.memory[2] = 16'h9001;
            dut.imem.memory[3] = instruction_code;
            dut.imem.memory[4] = 16'hA000;

            repeat (2) @(posedge clk);
            #1 reset = 1'b0;

            timeout = 0;

            while (halted !== 1'b1 && timeout < 100) begin
                @(posedge clk);
                #1;
                timeout = timeout + 1;
            end

            if (halted !== 1'b1) begin
                $display("FAIL: %0s - TIMEOUT", name);
                errors = errors + 1;
            end
            else if (
                serial_mode !== 1'b1 ||
                dut.rf.registers[3] !== expected_result ||
                dut.flag_z !== expected_z ||
                dut.flag_c !== expected_c ||
                dut.flag_n !== expected_n ||
                dut.flag_v !== expected_v
            ) begin
                $display("FAIL: %0s", name);
                $display("  RESULT expected=%h actual=%h",
                    expected_result, dut.rf.registers[3]);
                $display("  FLAGS  expected ZCNV=%b%b%b%b actual=%b%b%b%b",
                    expected_z, expected_c, expected_n, expected_v,
                    dut.flag_z, dut.flag_c, dut.flag_n, dut.flag_v);
                errors = errors + 1;
            end
            else begin
                $display("PASS: %0s RESULT=%h FLAGS ZCNV=%b%b%b%b",
                    name, dut.rf.registers[3],
                    dut.flag_z, dut.flag_c, dut.flag_n, dut.flag_v);
                passed = passed + 1;
            end
        end
    endtask

    initial begin
        clk = 0;
        reset = 1;
        errors = 0;
        passed = 0;

        // ADD: 5 + 3 = 8
        // N=1, V=1
        run_case(16'h0650, 5, 3, 8, 0, 0, 1, 1, "ADD_OVERFLOW");

        // ADD: 15 + 1 = 0 (4-bit result)
        // Z=1, C=1
        run_case(16'h0650, 15, 1, 0, 1, 1, 0, 0, "ADD_CARRY_ZERO");

        // SUB: 5 - 3 = 2
        // C=1 means no borrow
        run_case(16'h0651, 5, 3, 2, 0, 1, 0, 0, "SUB_NO_BORROW");

        // SUB: 3 - 5 = 14
        // Borrow, negative result
        run_case(16'h0651, 3, 5, 14, 0, 0, 1, 0, "SUB_BORROW");

        // SUB: 7 - 15 = 8
        // Signed overflow
        run_case(16'h0651, 7, 15, 8, 0, 0, 1, 1, "SUB_OVERFLOW");

        // AND: 5 & 3 = 1
        run_case(16'h0652, 5, 3, 1, 0, 0, 0, 0, "AND_NORMAL");

        // AND: 5 & 0 = 0
        run_case(16'h0652, 5, 0, 0, 1, 0, 0, 0, "AND_ZERO");

        // OR: 5 | 3 = 7
        run_case(16'h0653, 5, 3, 7, 0, 0, 0, 0, "OR_NORMAL");

        // XOR: 5 ^ 5 = 0
        run_case(16'h0654, 5, 5, 0, 1, 0, 0, 0, "XOR_ZERO");

        // NOT: ~5 = 10
        run_case(16'h0645, 5, 0, 10, 0, 0, 1, 0, "NOT_NEGATIVE");

        // SHL: 8 << 1 = 0, shifted-out bit = 1
        run_case(16'h0646, 8, 0, 0, 1, 1, 0, 0, "SHL_CARRY_ZERO");

        // SHR: 5 >> 1 = 2, shifted-out bit = 1
        run_case(16'h0647, 5, 0, 2, 0, 1, 0, 0, "SHR_CARRY");

        $display("--------------------------------");
        $display("SERIAL FLAGS INTEGRATION SUMMARY");
        $display("PASSED: %0d", passed);
        $display("FAILED: %0d", errors);
        $display("TOTAL:  %0d", passed + errors);

        if (errors == 0 && passed == 12)
            $display("ALL SERIAL FLAGS INTEGRATION TESTS PASSED!");
        else
            $display("SERIAL FLAGS INTEGRATION TESTS FAILED!");

        $finish;
    end

    initial begin
        #20000;
        $display("FAIL: GLOBAL TEST TIMEOUT");
        $finish;
    end

endmodule
