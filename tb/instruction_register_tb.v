`timescale 1ns/1ps

module instruction_register_tb;

    reg clk;
    reg reset;
    reg load;
    reg [15:0] instruction_in;
    wire [15:0] instruction_out;

    integer errors = 0;

    instruction_register uut (
        .clk(clk),
        .reset(reset),
        .load(load),
        .instruction_in(instruction_in),
        .instruction_out(instruction_out)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0;
        reset = 0;
        load = 0;
        instruction_in = 16'h0000;

        // Test 1: Reset
        reset = 1;
        @(posedge clk);
        #1;
        if (instruction_out == 16'h0000)
            $display("PASS: Reset");
        else begin
            $display("FAIL: Reset");
            errors = errors + 1;
        end

        // Test 2: Load
        reset = 0;
        load = 1;
        instruction_in = 16'hABCD;
        @(posedge clk);
        #1;
        if (instruction_out == 16'hABCD)
            $display("PASS: Instruction load");
        else begin
            $display("FAIL: Instruction load");
            errors = errors + 1;
        end

        // Test 3: Hold
        load = 0;
        instruction_in = 16'h1234;
        @(posedge clk);
        #1;
        if (instruction_out == 16'hABCD)
            $display("PASS: Instruction hold");
        else begin
            $display("FAIL: Instruction hold");
            errors = errors + 1;
        end

        // Test 4: Load another instruction
        load = 1;
        instruction_in = 16'h5678;
        @(posedge clk);
        #1;
        if (instruction_out == 16'h5678)
            $display("PASS: Second instruction load");
        else begin
            $display("FAIL: Second instruction load");
            errors = errors + 1;
        end

        $display("------------------------------");
        if (errors == 0)
            $display("ALL INSTRUCTION REGISTER TESTS PASSED!");
        else
            $display("FAILED: %0d errors", errors);

        $finish;
    end

endmodule
