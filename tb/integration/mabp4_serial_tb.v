`timescale 1ns/1ps

module mabp4_serial_tb;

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
        // 2: SETMODE Serial
        // 3: SUB R3, R1, R2
        // 4: HALT

        dut.imem.memory[0] = 16'h4205;
        dut.imem.memory[1] = 16'h4403;
        dut.imem.memory[2] = 16'h9001;
        dut.imem.memory[3] = 16'h0651;
        dut.imem.memory[4] = 16'hA000;

        repeat (2) @(posedge clk);
        #1 reset = 0;

        while (!halted && cycles < 100) begin
            @(posedge clk);
            #1;
            cycles = cycles + 1;
        end

        $display("===== SERIAL PROCESSOR TEST =====");
        $display("R1 = %0d", dut.rf.registers[1]);
        $display("R2 = %0d", dut.rf.registers[2]);
        $display("R3 = %0d", dut.rf.registers[3]);
        $display("SERIAL MODE = %b", serial_mode);
        $display("PC = %0d", pc);
        $display("HALTED = %b", halted);
        $display("TOTAL CLOCK CYCLES = %0d", cycles);

        if (dut.rf.registers[1] !== 4'd5) begin
            $display("FAIL: LDI R1");
            errors = errors + 1;
        end else
            $display("PASS: LDI R1");

        if (dut.rf.registers[2] !== 4'd3) begin
            $display("FAIL: LDI R2");
            errors = errors + 1;
        end else
            $display("PASS: LDI R2");

        if (serial_mode !== 1'b1) begin
            $display("FAIL: SETMODE Serial");
            errors = errors + 1;
        end else
            $display("PASS: SETMODE Serial");

        if (dut.rf.registers[3] !== 4'd2) begin
            $display("FAIL: Serial SUB");
            errors = errors + 1;
        end else
            $display("PASS: Serial SUB");

        if (halted !== 1'b1) begin
            $display("FAIL: HALT or TIMEOUT");
            errors = errors + 1;
        end else
            $display("PASS: HALT");

        $display("------------------------------");
        $display("TOTAL ERRORS: %0d", errors);

        if (errors == 0)
            $display("SERIAL PROCESSOR TEST PASSED!");
        else
            $display("SERIAL PROCESSOR TEST FAILED!");

        $finish;
    end

endmodule
