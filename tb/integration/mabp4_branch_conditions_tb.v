`timescale 1ns/1ps

module mabp4_branch_conditions_tb;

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
        input [2:0] cond;
        input [3:0] a, b;
        input [15:0] alu_instruction;
        input expected_taken;
        input [255:0] test_name;

        reg [15:0] branch_instruction;

        begin
            reset = 1;

            branch_instruction = 16'h7002 | (cond << 9);

            dut.imem.memory[0] = 16'h4200 | a;
            dut.imem.memory[1] = 16'h4400 | b;
            dut.imem.memory[2] = alu_instruction;
            dut.imem.memory[3] = branch_instruction;
            dut.imem.memory[4] = 16'h4801;
            dut.imem.memory[5] = 16'hA000;
            dut.imem.memory[6] = 16'h4A07;
            dut.imem.memory[7] = 16'hA000;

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
            else if (expected_taken) begin
                if (dut.rf.registers[4] === 4'd0 &&
                    dut.rf.registers[5] === 4'd7 &&
                    pc === 8'd7) begin
                    $display("PASS: %0s - TAKEN", test_name);
                    passed = passed + 1;
                end
                else begin
                    $display("FAIL: %0s - expected taken, R4=%0d R5=%0d PC=%0d",
                        test_name, dut.rf.registers[4],
                        dut.rf.registers[5], pc);
                    errors = errors + 1;
                end
            end
            else begin
                if (dut.rf.registers[4] === 4'd1 &&
                    dut.rf.registers[5] === 4'd0 &&
                    pc === 8'd5) begin
                    $display("PASS: %0s - NOT TAKEN", test_name);
                    passed = passed + 1;
                end
                else begin
                    $display("FAIL: %0s - expected not taken, R4=%0d R5=%0d PC=%0d",
                        test_name, dut.rf.registers[4],
                        dut.rf.registers[5], pc);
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

        // ALWAYS
        run_case(3'b000, 5, 5, 16'h0651, 1,
                 "ALWAYS");

        // Z
        run_case(3'b001, 5, 5, 16'h0651, 1,
                 "Z true");
        run_case(3'b001, 5, 3, 16'h0651, 0,
                 "Z false");

        // NOT Z
        run_case(3'b010, 5, 3, 16'h0651, 1,
                 "NOT Z true");
        run_case(3'b010, 5, 5, 16'h0651, 0,
                 "NOT Z false");

        // C
        run_case(3'b011, 15, 1, 16'h0650, 1,
                 "C true");
        run_case(3'b011, 1, 1, 16'h0650, 0,
                 "C false");

        // NOT C
        run_case(3'b100, 1, 1, 16'h0650, 1,
                 "NOT C true");
        run_case(3'b100, 15, 1, 16'h0650, 0,
                 "NOT C false");

        // N
        run_case(3'b101, 0, 0, 16'h0645, 1,
                 "N true");
        run_case(3'b101, 8, 0, 16'h0645, 0,
                 "N false");

        // V
        run_case(3'b110, 7, 1, 16'h0650, 1,
                 "V true");
        run_case(3'b110, 1, 1, 16'h0650, 0,
                 "V false");

        $display("--------------------------------");
        $display("BRANCH CONDITIONS SUMMARY");
        $display("PASSED: %0d", passed);
        $display("FAILED: %0d", errors);

        if (errors == 0 && passed == 13)
            $display("ALL BRANCH CONDITION TESTS PASSED!");
        else
            $display("BRANCH CONDITION TESTS FAILED!");

        $finish;
    end

    initial begin
        #500000;
        $display("FAIL: GLOBAL TEST TIMEOUT");
        $finish;
    end

endmodule
