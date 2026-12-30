`timescale 1ns/1ps

module mabp4_serial_alu_matrix_tb;

    reg clk;
    reg reset;

    wire halted;
    wire [7:0] pc;
    wire serial_mode;

    integer errors;
    integer passed;
    integer i;

    reg [15:0] alu_instruction [0:7];
    reg [3:0] expected_result [0:7];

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
        input [3:0] expected;
        input [127:0] name;

        integer timeout;
        begin
            reset = 1'b1;

            repeat (2) @(posedge clk);
            #1;

            // Program:
            // 0: LDI R1, 5
            // 1: LDI R2, 3
            // 2: SETMODE Serial
            // 3: ALU operation
            // 4: HALT

            dut.imem.memory[0] = 16'h4205;
            dut.imem.memory[1] = 16'h4403;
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
            else if (serial_mode !== 1'b1) begin
                $display("FAIL: %0s - SERIAL MODE NOT ENABLED", name);
                errors = errors + 1;
            end
            else if (dut.rf.registers[3] !== expected) begin
                $display("FAIL: %0s expected=%0d actual=%0d",
                         name, expected, dut.rf.registers[3]);
                errors = errors + 1;
            end
            else begin
                $display("PASS: %0s result=%0d", name,
                         dut.rf.registers[3]);
                passed = passed + 1;
            end
        end
    endtask

    initial begin
        clk = 0;
        reset = 1;
        errors = 0;
        passed = 0;

        run_case(16'h0650, 4'd8,  "SERIAL_ADD");
        run_case(16'h0651, 4'd2,  "SERIAL_SUB");
        run_case(16'h0652, 4'd1,  "SERIAL_AND");
        run_case(16'h0653, 4'd7,  "SERIAL_OR");
        run_case(16'h0654, 4'd6,  "SERIAL_XOR");
        run_case(16'h0645, 4'd10, "SERIAL_NOT");
        run_case(16'h0646, 4'd10, "SERIAL_SHL1");
        run_case(16'h0647, 4'd2,  "SERIAL_SHR1");

        $display("--------------------------------");
        $display("SERIAL ALU INTEGRATION SUMMARY");
        $display("PASSED: %0d", passed);
        $display("FAILED: %0d", errors);
        $display("TOTAL:  %0d", passed + errors);

        if (errors == 0 && passed == 8)
            $display("ALL SERIAL ALU INTEGRATION TESTS PASSED!");
        else
            $display("SERIAL ALU INTEGRATION TESTS FAILED!");

        $finish;
    end

    initial begin
        #30000;
        $display("FAIL: GLOBAL TEST TIMEOUT");
        $finish;
    end

endmodule
