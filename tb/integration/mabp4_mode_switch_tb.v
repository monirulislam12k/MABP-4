`timescale 1ns/1ps

module mabp4_mode_switch_tb;

    reg clk;
    reg reset;

    wire halted;
    wire [7:0] pc;
    wire serial_mode;

    integer errors;
    integer passed;
    integer parallel_cycles;
    integer serial_cycles;
    integer mode_switches;
    integer timeout;

    reg previous_mode;

    mabp4_top dut (
        .clk(clk),
        .reset(reset),
        .halted(halted),
        .pc(pc),
        .serial_mode(serial_mode)
    );

    always #5 clk = ~clk;

    // Count actual ALU processing cycles and mode transitions.
    always @(posedge clk) begin
        if (!reset) begin
            if (dut.cu.state == 3'd2 &&
                (dut.opcode == 4'h0 ||
                 dut.opcode == 4'h1 ||
                 dut.opcode == 4'h2 ||
                 dut.opcode == 4'h3 ||
                 dut.opcode == 4'h8) &&
                !serial_mode)
                parallel_cycles = parallel_cycles + 1;

            if (dut.serial_unit.busy)
                serial_cycles = serial_cycles + 1;
        end

        #1;
        if (reset) begin
            previous_mode = serial_mode;
        end
        else begin
            if (serial_mode !== previous_mode)
                mode_switches = mode_switches + 1;

            previous_mode = serial_mode;
        end
    end

    initial begin
        clk = 0;
        reset = 1;

        errors = 0;
        passed = 0;
        parallel_cycles = 0;
        serial_cycles = 0;
        mode_switches = 0;
        previous_mode = 0;

        // Program:
        // 0: LDI R1, 5
        // 1: LDI R2, 3
        // 2: ADD R3, R1, R2       Parallel
        // 3: SETMODE Serial
        // 4: SUB R4, R1, R2       Serial
        // 5: SETMODE Parallel
        // 6: XOR R5, R1, R2       Parallel
        // 7: HALT

        dut.imem.memory[0] = 16'h4205;
        dut.imem.memory[1] = 16'h4403;
        dut.imem.memory[2] = 16'h0650;
        dut.imem.memory[3] = 16'h9001;
        dut.imem.memory[4] = 16'h0851;
        dut.imem.memory[5] = 16'h9000;
        dut.imem.memory[6] = 16'h0A54;
        dut.imem.memory[7] = 16'hA000;

        repeat (2) @(posedge clk);
        #1 reset = 0;

        timeout = 0;

        while (halted !== 1'b1 && timeout < 200) begin
            @(posedge clk);
            #1;
            timeout = timeout + 1;
        end

        $display("===== MODE SWITCHING TEST =====");

        if (halted !== 1'b1) begin
            $display("FAIL: Processor timeout");
            errors = errors + 1;
        end
        else begin
            $display("PASS: Processor reached HALT");
            passed = passed + 1;
        end

        if (dut.rf.registers[3] !== 4'd8) begin
            $display("FAIL: Parallel ADD expected 8, got %0d",
                     dut.rf.registers[3]);
            errors = errors + 1;
        end
        else begin
            $display("PASS: Parallel ADD = 8");
            passed = passed + 1;
        end

        if (dut.rf.registers[4] !== 4'd2) begin
            $display("FAIL: Serial SUB expected 2, got %0d",
                     dut.rf.registers[4]);
            errors = errors + 1;
        end
        else begin
            $display("PASS: Serial SUB = 2");
            passed = passed + 1;
        end

        if (dut.rf.registers[5] !== 4'd6) begin
            $display("FAIL: Parallel XOR expected 6, got %0d",
                     dut.rf.registers[5]);
            errors = errors + 1;
        end
        else begin
            $display("PASS: Parallel XOR = 6");
            passed = passed + 1;
        end

        if (serial_mode !== 1'b0 || mode_switches != 2) begin
            $display("FAIL: Mode switching final=%b switches=%0d",
                     serial_mode, mode_switches);
            errors = errors + 1;
        end
        else begin
            $display("PASS: Both mode transitions");
            passed = passed + 1;
        end

        if (parallel_cycles != 2) begin
            $display("FAIL: Expected 2 parallel cycles, got %0d",
                     parallel_cycles);
            errors = errors + 1;
        end
        else begin
            $display("PASS: Parallel processing cycles = %0d",
                     parallel_cycles);
            passed = passed + 1;
        end

        if (serial_cycles != 4) begin
            $display("FAIL: Expected 4 serial cycles, got %0d",
                     serial_cycles);
            errors = errors + 1;
        end
        else begin
            $display("PASS: Serial processing cycles = %0d",
                     serial_cycles);
            passed = passed + 1;
        end

        $display("--------------------------------");
        $display("MODE SWITCHING SUMMARY");
        $display("PASSED: %0d", passed);
        $display("FAILED: %0d", errors);
        $display("PARALLEL CYCLES: %0d", parallel_cycles);
        $display("SERIAL CYCLES: %0d", serial_cycles);
        $display("MODE SWITCHES: %0d", mode_switches);

        if (errors == 0 && passed == 7)
            $display("ALL MODE SWITCHING TESTS PASSED!");
        else
            $display("MODE SWITCHING TESTS FAILED!");

        $finish;
    end

    initial begin
        #30000;
        $display("FAIL: GLOBAL TEST TIMEOUT");
        $finish;
    end

endmodule
