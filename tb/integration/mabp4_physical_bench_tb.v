`timescale 1ns/1ps

module mabp4_physical_bench_tb;

    reg clk = 0;
    reg reset = 1;

    wire halted;
    wire [7:0] pc;
    wire serial_mode;

    integer cycles = 0;
    integer errors = 0;

    always #5 clk = ~clk;

    mabp4_top dut (
        .clk(clk),
        .reset(reset),
        .halted(halted),
        .pc(pc),
        .serial_mode(serial_mode)
    );

    initial begin
        repeat (3) @(posedge clk);
        #1 reset = 0;

        while (!halted && cycles < 300) begin
            @(posedge clk);
            #1 cycles = cycles + 1;
        end

        $display("========== PHYSICAL BENCHMARK TEST ==========");
        $display("HALTED = %0d", halted);
        $display("PC = %0d", pc);
        $display("CYCLES = %0d", cycles);
        $display("SERIAL MODE = %0d", serial_mode);

        $display("R1=%0d R2=%0d R3=%0d R4=%0d",
            dut.rf.registers[1],
            dut.rf.registers[2],
            dut.rf.registers[3],
            dut.rf.registers[4]);

        $display("R5=%0d R6=%0d R7=%0d",
            dut.rf.registers[5],
            dut.rf.registers[6],
            dut.rf.registers[7]);

        $display("MEM[3]=%0d", dut.dmem.memory[3]);

        if (!halted) begin
            $display("FAIL: Processor did not halt");
            errors = errors + 1;
        end

        if (dut.rf.registers[6] !== 4'd5) begin
            $display("FAIL: Load/store result incorrect");
            errors = errors + 1;
        end

        if (dut.dmem.memory[3] !== 4'd5) begin
            $display("FAIL: Data memory value incorrect");
            errors = errors + 1;
        end

        if (serial_mode !== 1'b0) begin
            $display("FAIL: Processor did not return to parallel mode");
            errors = errors + 1;
        end

        if (errors == 0)
            $display("PHYSICAL BENCHMARK TEST PASSED!");
        else
            $display("PHYSICAL BENCHMARK TEST FAILED: %0d errors", errors);

        $finish;
    end

endmodule
