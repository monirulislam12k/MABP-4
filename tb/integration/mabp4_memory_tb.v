`timescale 1ns/1ps

module mabp4_memory_tb;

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
        // 0: LDI R1, 9
        // 1: LDI R2, 3
        // 2: ST R1, [R2 + 0]
        // 3: LD R3, [R2 + 0]
        // 4: HALT

        dut.imem.memory[0] = 16'h4209;
        dut.imem.memory[1] = 16'h4403;
        dut.imem.memory[2] = 16'h6280;
        dut.imem.memory[3] = 16'h5680;
        dut.imem.memory[4] = 16'hA000;

        repeat (2) @(posedge clk);
        #1 reset = 0;

        while (!halted && cycles < 100) begin
            @(posedge clk);
            #1;
            cycles = cycles + 1;
        end

        $display("===== MEMORY PROCESSOR TEST =====");
        $display("R1 = %0d", dut.rf.registers[1]);
        $display("R2 = %0d", dut.rf.registers[2]);
        $display("R3 = %0d", dut.rf.registers[3]);
        $display("MEM[3] = %0d", dut.dmem.memory[3]);
        $display("PC = %0d", pc);
        $display("HALTED = %b", halted);
        $display("TOTAL CLOCK CYCLES = %0d", cycles);

        if (dut.rf.registers[1] !== 4'd9) begin
            $display("FAIL: LDI R1");
            errors = errors + 1;
        end else
            $display("PASS: LDI R1");

        if (dut.dmem.memory[3] !== 4'd9) begin
            $display("FAIL: STORE");
            errors = errors + 1;
        end else
            $display("PASS: STORE");

        if (dut.rf.registers[3] !== 4'd9) begin
            $display("FAIL: LOAD");
            errors = errors + 1;
        end else
            $display("PASS: LOAD");

        if (halted !== 1'b1) begin
            $display("FAIL: HALT or TIMEOUT");
            errors = errors + 1;
        end else
            $display("PASS: HALT");

        $display("------------------------------");
        $display("TOTAL ERRORS: %0d", errors);

        if (errors == 0)
            $display("MEMORY PROCESSOR TEST PASSED!");
        else
            $display("MEMORY PROCESSOR TEST FAILED!");

        $finish;
    end

endmodule
