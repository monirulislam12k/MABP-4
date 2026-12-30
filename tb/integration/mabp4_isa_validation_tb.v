`timescale 1ns/1ps

module mabp4_isa_validation_tb;

    reg clk;
    reg reset;

    wire halted;
    wire [7:0] pc;
    wire serial_mode;

    integer errors;
    integer passed;
    integer timeout;

    mabp4_top dut (
        .clk(clk),
        .reset(reset),
        .halted(halted),
        .pc(pc),
        .serial_mode(serial_mode)
    );

    always #5 clk = ~clk;

    task run_invalid_test;
        input [15:0] instruction;
        input [255:0] test_name;
        begin
            reset = 1;
            dut.imem.memory[0] = instruction;

            repeat (2) @(posedge clk);
            #1 reset = 0;

            timeout = 0;
            while (halted !== 1'b1 && timeout < 30) begin
                @(posedge clk);
                #1;
                timeout = timeout + 1;
            end

            if (halted === 1'b1 && pc === 8'd0) begin
                $display("PASS: %0s", test_name);
                passed = passed + 1;
            end else begin
                $display("FAIL: %0s | halted=%b PC=%0d",
                         test_name, halted, pc);
                errors = errors + 1;
            end
        end
    endtask

    initial begin
        clk = 0;
        reset = 1;
        errors = 0;
        passed = 0;
        timeout = 0;

        // Invalid opcode
        run_invalid_test(16'hC000, "Reserved opcode C");

        // Invalid NOT: RS2 must be zero
        run_invalid_test(16'h065D, "Invalid R-format NOT");

        // Immediate ALU: IMM[5:4] must be zero
        run_invalid_test(16'h4630, "Invalid immediate ALU reserved bits");

        // LDI: RS1 must be zero
        run_invalid_test(16'h4241, "Invalid LDI RS1 field");

        // LDI: IMM[5:4] must be zero
        run_invalid_test(16'h4230, "Invalid LDI reserved bits");

        // LD: IMM[5:4] must be zero
        run_invalid_test(16'h5630, "Invalid LD reserved bits");

        // ST: IMM[5:4] must be zero
        run_invalid_test(16'h6630, "Invalid ST reserved bits");

        // Branch condition 111 is reserved
        run_invalid_test(16'h7E00, "Invalid branch condition");

        // SETMODE: RD must be zero
        run_invalid_test(16'h9200, "Invalid SETMODE RD");

        // SETMODE: RS1 must be zero
        run_invalid_test(16'h9040, "Invalid SETMODE RS1");

        // SETMODE: IMM[5:1] must be zero
        run_invalid_test(16'h9002, "Invalid SETMODE reserved bits");

        // HALT unused fields must be zero
        run_invalid_test(16'hA200, "Invalid HALT fields");

        // NOP unused fields must be zero
        run_invalid_test(16'hB001, "Invalid NOP fields");

        $display("--------------------------------");
        $display("ISA VALIDATION SUMMARY");
        $display("PASSED: %0d", passed);
        $display("FAILED: %0d", errors);

        if (errors == 0 && passed == 13)
            $display("ALL ISA VALIDATION TESTS PASSED!");
        else
            $display("ISA VALIDATION TESTS FAILED!");

        $finish;
    end

    initial begin
        #100000;
        $display("FAIL: GLOBAL TEST TIMEOUT");
        $finish;
    end

endmodule
