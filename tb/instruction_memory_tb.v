`timescale 1ns/1ps

module instruction_memory_tb;

    reg [7:0] address;
    wire [15:0] instruction;

    integer i;
    integer errors = 0;

    instruction_memory uut (
        .address(address),
        .instruction(instruction)
    );

    initial begin
        // Check initialization
        for (i = 0; i < 256; i = i + 1) begin
            address = i;
            #1;

            if (instruction !== 16'h0000) begin
                $display("FAIL: Init address=%0d", i);
                errors = errors + 1;
            end
        end

        // Write test instructions directly into simulation memory
        uut.memory[0]   = 16'h1234;
        uut.memory[1]   = 16'hABCD;
        uut.memory[127] = 16'h5678;
        uut.memory[255] = 16'hFFFF;

        // Read test
        address = 8'd0;
        #1;
        if (instruction !== 16'h1234) errors = errors + 1;
        else $display("PASS: Address 0");

        address = 8'd1;
        #1;
        if (instruction !== 16'hABCD) errors = errors + 1;
        else $display("PASS: Address 1");

        address = 8'd127;
        #1;
        if (instruction !== 16'h5678) errors = errors + 1;
        else $display("PASS: Address 127");

        address = 8'd255;
        #1;
        if (instruction !== 16'hFFFF) errors = errors + 1;
        else $display("PASS: Address 255");

        $display("--------------------------------");

        if (errors == 0)
            $display("ALL INSTRUCTION MEMORY TESTS PASSED!");
        else
            $display("FAILED: %0d errors", errors);

        $finish;
    end

endmodule
