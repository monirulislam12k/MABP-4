`timescale 1ns/1ps

module mabp4_branch_tb;

    reg clk;
    reg reset;

    wire halted;
    wire [7:0] pc;
    wire serial_mode;

    integer errors;
    integer cycles;

    mabp4_top dut (
        .clk(clk),
        .reset(reset),
        .halted(halted),
        .pc(pc),
        .serial_mode(serial_mode)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0;
        reset = 1;
        errors = 0;
        cycles = 0;

        // Program:
        // 0: LDI R1, 5
        // 1: LDI R2, 5
        // 2: SUB R3, R1, R2       ; result zero, Z=1
        // 3: BR Z, +2             ; taken: skip address 4,5
        // 4: LDI R4, 1            ; must be skipped
        // 5: LDI R5, 2            ; must be skipped
        // 6: LDI R6, 7            ; target
        // 7: BR Z, +1             ; taken: skip address 8
        // 8: LDI R7, 3            ; must be skipped
        // 9: HALT

        dut.imem.memory[0] = 16'h4205;
        dut.imem.memory[1] = 16'h4405;
        dut.imem.memory[2] = 16'h0651;
        dut.imem.memory[3] = 16'h7202;
        dut.imem.memory[4] = 16'h4801;
        dut.imem.memory[5] = 16'h4A02;
        dut.imem.memory[6] = 16'h4C07;
        dut.imem.memory[7] = 16'h7201;
        dut.imem.memory[8] = 16'h4E03;
        dut.imem.memory[9] = 16'hA000;

        repeat (2) @(posedge clk);
        #1 reset = 0;

        while (!halted && cycles < 150) begin
            @(posedge clk);
            #1;
            cycles = cycles + 1;
        end

        $display("===== BRANCH PROCESSOR TEST =====");
        $display("R1 = %0d", dut.rf.registers[1]);
        $display("R2 = %0d", dut.rf.registers[2]);
        $display("R3 = %0d", dut.rf.registers[3]);
        $display("R4 = %0d", dut.rf.registers[4]);
        $display("R5 = %0d", dut.rf.registers[5]);
        $display("R6 = %0d", dut.rf.registers[6]);
        $display("R7 = %0d", dut.rf.registers[7]);
        $display("PC = %0d", pc);
        $display("HALTED = %b", halted);
        $display("TOTAL CLOCK CYCLES = %0d", cycles);

        if (dut.rf.registers[3] !== 4'd0) begin
            $display("FAIL: SUB ZERO RESULT");
            errors = errors + 1;
        end else
            $display("PASS: SUB ZERO RESULT");

        if (dut.rf.registers[4] !== 4'd0) begin
            $display("FAIL: FIRST BRANCH");
            errors = errors + 1;
        end else
            $display("PASS: FIRST BRANCH SKIPPED INSTRUCTIONS");

        if (dut.rf.registers[5] !== 4'd0) begin
            $display("FAIL: FIRST BRANCH TARGET");
            errors = errors + 1;
        end else
            $display("PASS: FIRST BRANCH TARGET");

        if (dut.rf.registers[6] !== 4'd7) begin
            $display("FAIL: FIRST BRANCH DESTINATION");
            errors = errors + 1;
        end else
            $display("PASS: FIRST BRANCH DESTINATION");

        if (dut.rf.registers[7] !== 4'd0) begin
            $display("FAIL: SECOND BRANCH");
            errors = errors + 1;
        end else
            $display("PASS: SECOND BRANCH SKIPPED INSTRUCTION");

        if (pc !== 8'd9) begin
            $display("FAIL: FINAL PC");
            errors = errors + 1;
        end else
            $display("PASS: FINAL PC");

        if (halted !== 1'b1) begin
            $display("FAIL: HALT OR TIMEOUT");
            errors = errors + 1;
        end else
            $display("PASS: HALT");

        $display("------------------------------");
        $display("TOTAL ERRORS: %0d", errors);

        if (errors == 0)
            $display("BRANCH PROCESSOR TEST PASSED!");
        else
            $display("BRANCH PROCESSOR TEST FAILED!");

        $finish;
    end

endmodule
