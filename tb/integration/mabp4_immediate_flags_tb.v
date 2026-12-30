`timescale 1ns/1ps

module mabp4_immediate_flags_tb;

    reg clk, reset;
    wire halted;
    wire [7:0] pc;
    wire serial_mode;

    integer errors, passed, timeout;

    mabp4_top dut (
        .clk(clk),
        .reset(reset),
        .halted(halted),
        .pc(pc),
        .serial_mode(serial_mode)
    );

    always #5 clk = ~clk;

    task run_case;
        input [3:0] initial_value;
        input [15:0] instruction;
        input [3:0] expected_result;
        input [3:0] expected_flags;
        input [255:0] test_name;

        begin
            reset = 1;

            dut.imem.memory[0] = 16'h4200 | initial_value;
            dut.imem.memory[1] = instruction;
            dut.imem.memory[2] = 16'hA000;

            repeat (2) @(posedge clk);
            #1 reset = 0;

            timeout = 0;

            while (halted !== 1'b1 && timeout < 100) begin
                @(posedge clk);
                #1;
                timeout = timeout + 1;
            end

            if (halted !== 1'b1) begin
                $display("FAIL: %0s - TIMEOUT", test_name);
                errors = errors + 1;
            end
            else begin
                if (dut.rf.registers[2] === expected_result) begin
                    $display("PASS: %0s result", test_name);
                    passed = passed + 1;
                end
                else begin
                    $display("FAIL: %0s result expected=%h got=%h",
                        test_name, expected_result, dut.rf.registers[2]);
                    errors = errors + 1;
                end

                if ({dut.flag_z, dut.flag_c,
                     dut.flag_n, dut.flag_v} === expected_flags) begin
                    $display("PASS: %0s flags = %b",
                        test_name, expected_flags);
                    passed = passed + 1;
                end
                else begin
                    $display("FAIL: %0s flags expected=%b got=%b",
                        test_name, expected_flags,
                        {dut.flag_z, dut.flag_c,
                         dut.flag_n, dut.flag_v});
                    errors = errors + 1;
                end
            end
        end
    endtask

    initial begin
        clk = 0;
        reset = 1;
        errors = 0;
        passed = 0;
        timeout = 0;

        // ADDI R2, R1, 3
        run_case(4'd5, 16'h1443, 4'd8, 4'b0011,
                 "ADDI signed overflow");

        // ADDI R2, R1, 1
        run_case(4'd15, 16'h1441, 4'd0, 4'b1100,
                 "ADDI carry and zero");

        // ANDI R2, R1, 0
        run_case(4'd5, 16'h2440, 4'd0, 4'b1000,
                 "ANDI zero");

        // ORI R2, R1, 1
        run_case(4'd8, 16'h3441, 4'd9, 4'b0010,
                 "ORI negative");

        // XORI R2, R1, 5
        run_case(4'd5, 16'h8445, 4'd0, 4'b1000,
                 "XORI zero");

        $display("--------------------------------");
        $display("IMMEDIATE FLAGS SUMMARY");
        $display("PASSED: %0d", passed);
        $display("FAILED: %0d", errors);

        if (errors == 0 && passed == 10)
            $display("ALL IMMEDIATE FLAGS TESTS PASSED!");
        else
            $display("IMMEDIATE FLAGS TESTS FAILED!");

        $finish;
    end

    initial begin
        #100000;
        $display("FAIL: GLOBAL TEST TIMEOUT");
        $finish;
    end

endmodule
