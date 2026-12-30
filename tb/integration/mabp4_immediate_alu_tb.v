`timescale 1ns/1ps

module mabp4_immediate_alu_tb;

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

    initial begin
        clk = 0;
        reset = 1;
        errors = 0;
        passed = 0;

        // LDI R1, 5
        dut.imem.memory[0] = 16'h4205;

        // ADDI R2, R1, 3 => 8
        dut.imem.memory[1] = 16'h1443;

        // ANDI R3, R1, 3 => 1
        dut.imem.memory[2] = 16'h2643;

        // ORI R4, R1, 2 => 7
        dut.imem.memory[3] = 16'h3842;

        // XORI R5, R1, 3 => 6
        dut.imem.memory[4] = 16'h8A43;

        // HALT
        dut.imem.memory[5] = 16'hA000;

        repeat (2) @(posedge clk);
        #1 reset = 0;

        timeout = 0;
        while (halted !== 1'b1 && timeout < 200) begin
            @(posedge clk);
            #1;
            timeout = timeout + 1;
        end

        $display("===== IMMEDIATE ALU TEST =====");

        if (halted === 1'b1) begin
            $display("PASS: Processor reached HALT");
            passed = passed + 1;
        end else begin
            $display("FAIL: Processor timeout");
            errors = errors + 1;
        end

        if (dut.rf.registers[2] === 4'd8) begin
            $display("PASS: ADDI = 8");
            passed = passed + 1;
        end else begin
            $display("FAIL: ADDI expected 8, got %0d",
                     dut.rf.registers[2]);
            errors = errors + 1;
        end

        if (dut.rf.registers[3] === 4'd1) begin
            $display("PASS: ANDI = 1");
            passed = passed + 1;
        end else begin
            $display("FAIL: ANDI expected 1, got %0d",
                     dut.rf.registers[3]);
            errors = errors + 1;
        end

        if (dut.rf.registers[4] === 4'd7) begin
            $display("PASS: ORI = 7");
            passed = passed + 1;
        end else begin
            $display("FAIL: ORI expected 7, got %0d",
                     dut.rf.registers[4]);
            errors = errors + 1;
        end

        if (dut.rf.registers[5] === 4'd6) begin
            $display("PASS: XORI = 6");
            passed = passed + 1;
        end else begin
            $display("FAIL: XORI expected 6, got %0d",
                     dut.rf.registers[5]);
            errors = errors + 1;
        end

        $display("--------------------------------");
        $display("PASSED: %0d", passed);
        $display("FAILED: %0d", errors);

        if (errors == 0 && passed == 5)
            $display("ALL IMMEDIATE ALU TESTS PASSED!");
        else
            $display("IMMEDIATE ALU TESTS FAILED!");

        $finish;
    end

    initial begin
        #100000;
        $display("FAIL: GLOBAL TEST TIMEOUT");
        $finish;
    end

endmodule
