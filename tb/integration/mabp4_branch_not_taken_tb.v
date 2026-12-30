`timescale 1ns/1ps

module mabp4_branch_not_taken_tb;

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
        // 1: LDI R2, 3
        // 2: SUB R3, R1, R2       ; result 2, Z=0
        // 3: BR Z, +2             ; NOT taken
        // 4: LDI R4, 6            ; must execute
        // 5: HALT

        dut.imem.memory[0] = 16'h4205;
        dut.imem.memory[1] = 16'h4403;
        dut.imem.memory[2] = 16'h0651;
        dut.imem.memory[3] = 16'h7202;
        dut.imem.memory[4] = 16'h4806;
        dut.imem.memory[5] = 16'hA000;

        repeat (2) @(posedge clk);
        #1 reset = 0;

        while (!halted && cycles < 100) begin
            @(posedge clk);
            #1;
            cycles = cycles + 1;
        end

        $display("===== BRANCH NOT TAKEN TEST =====");
        $display("R3 = %0d", dut.rf.registers[3]);
        $display("R4 = %0d", dut.rf.registers[4]);
        $display("Z FLAG = %b", dut.flags.z);
        $display("PC = %0d", pc);
        $display("HALTED = %b", halted);
        $display("TOTAL CLOCK CYCLES = %0d", cycles);

        if (dut.rf.registers[3] !== 4'd2) begin
            $display("FAIL: SUB RESULT");
            errors = errors + 1;
        end else
            $display("PASS: SUB RESULT");

        if (dut.flags.z !== 1'b0) begin
            $display("FAIL: ZERO FLAG");
            errors = errors + 1;
        end else
            $display("PASS: ZERO FLAG = 0");

        if (dut.rf.registers[4] !== 4'd6) begin
            $display("FAIL: BRANCH NOT TAKEN");
            errors = errors + 1;
        end else
            $display("PASS: BRANCH NOT TAKEN");

        if (pc !== 8'd5) begin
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
            $display("BRANCH NOT TAKEN TEST PASSED!");
        else
            $display("BRANCH NOT TAKEN TEST FAILED!");

        $finish;
    end

endmodule
