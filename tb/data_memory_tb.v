`timescale 1ns/1ps

module data_memory_tb;

    reg clk;
    reg reset;
    reg mem_write;
    reg [3:0] address;
    reg [3:0] write_data;
    wire [3:0] read_data;

    integer errors = 0;

    data_memory uut (
        .clk(clk),
        .reset(reset),
        .mem_write(mem_write),
        .address(address),
        .write_data(write_data),
        .read_data(read_data)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0;
        reset = 0;
        mem_write = 0;
        address = 0;
        write_data = 0;

        // Test 1: Reset
        reset = 1;
        @(posedge clk);
        #1;
        if (read_data === 4'b0000)
            $display("PASS: Reset");
        else begin
            $display("FAIL: Reset");
            errors = errors + 1;
        end

        // Test 2: Write
        reset = 0;
        mem_write = 1;
        address = 4'd3;
        write_data = 4'hA;
        @(posedge clk);
        #1;
        if (read_data === 4'hA)
            $display("PASS: Memory write");
        else begin
            $display("FAIL: Memory write");
            errors = errors + 1;
        end

        // Test 3: Read
        mem_write = 0;
        address = 4'd3;
        #1;
        if (read_data === 4'hA)
            $display("PASS: Memory read");
        else begin
            $display("FAIL: Memory read");
            errors = errors + 1;
        end

        // Test 4: Write protection
        address = 4'd3;
        write_data = 4'h5;
        @(posedge clk);
        #1;
        if (read_data === 4'hA)
            $display("PASS: Write enable protection");
        else begin
            $display("FAIL: Write enable protection");
            errors = errors + 1;
        end

        // Test 5: Independent addresses
        mem_write = 1;
        address = 4'd7;
        write_data = 4'hC;
        @(posedge clk);
        #1;

        address = 4'd3;
        #1;
        if (read_data === 4'hA) begin
            address = 4'd7;
            #1;
            if (read_data === 4'hC)
                $display("PASS: Independent memory locations");
            else begin
                $display("FAIL: Independent memory locations");
                errors = errors + 1;
            end
        end
        else begin
            $display("FAIL: Original memory location changed");
            errors = errors + 1;
        end

        $display("------------------------------");
        if (errors == 0)
            $display("ALL DATA MEMORY TESTS PASSED!");
        else
            $display("FAILED: %0d errors", errors);

        $finish;
    end

endmodule
