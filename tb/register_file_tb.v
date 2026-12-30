
`timescale 1ns/1ps

module register_file_tb;

    reg clk = 0;
    reg reset;
    reg [2:0] read_addr_a, read_addr_b;
    reg [2:0] write_addr;
    reg [3:0] write_data;
    reg write_enable;

    wire [3:0] read_data_a, read_data_b;

    reg [3:0] expected [0:7];

    integer i, j, k;
    integer tests = 0;

    register_file DUT (
        .clk(clk),
        .reset(reset),
        .read_addr_a(read_addr_a),
        .read_addr_b(read_addr_b),
        .write_addr(write_addr),
        .write_data(write_data),
        .write_enable(write_enable),
        .read_data_a(read_data_a),
        .read_data_b(read_data_b)
    );

    always #5 clk = ~clk;

    task write_register;
        input [2:0] address;
        input [3:0] data;
        begin
            @(negedge clk);
            write_addr = address;
            write_data = data;
            write_enable = 1;

            @(posedge clk);
            #1;
            write_enable = 0;
        end
    endtask

    initial begin

        $dumpfile("sim/register_file.vcd");
        $dumpvars(0, register_file_tb);

        reset = 1;
        write_enable = 0;
        write_addr = 0;
        write_data = 0;
        read_addr_a = 0;
        read_addr_b = 0;

        // Initial reset
        repeat (2) @(posedge clk);
        #1;
        reset = 0;

        // Initialize expected values
        for (i = 0; i < 8; i = i + 1)
            expected[i] = 0;

        // TEST 1: All 16 values in R1-R7
        for (i = 1; i < 8; i = i + 1) begin
            for (j = 0; j < 16; j = j + 1) begin

                write_register(i, j);

                expected[i] = j;

                read_addr_a = i;
                #1;

                if (read_data_a !== expected[i])
                    $fatal(1, "FAIL: Data test R%0d value %0d",
                           i, j);

                tests = tests + 1;
            end
        end

        $display("PASS: All 112 register data tests");

        // TEST 2: All 64 read address combinations
        for (i = 0; i < 8; i = i + 1) begin
            for (j = 0; j < 8; j = j + 1) begin

                read_addr_a = i;
                read_addr_b = j;
                #1;

                if (read_data_a !== expected[i])
                    $fatal(1, "FAIL: Read port A address %0d", i);

                if (read_data_b !== expected[j])
                    $fatal(1, "FAIL: Read port B address %0d", j);

                tests = tests + 1;
            end
        end

        $display("PASS: All 64 dual-read address combinations");

        // TEST 3: Write enable disabled
        write_enable = 0;
        write_addr = 3;
        write_data = 4'b1111;

        @(posedge clk);
        #1;

        read_addr_a = 3;
        #1;

        if (read_data_a !== expected[3])
            $fatal(1, "FAIL: Write enable protection");

        tests = tests + 1;

        $display("PASS: Write enable protection");

        // TEST 4: R0 write protection
        write_register(0, 4'b1111);

        read_addr_a = 0;
        read_addr_b = 0;
        #1;

        if (read_data_a !== 0 || read_data_b !== 0)
            $fatal(1, "FAIL: R0 protection");

        tests = tests + 1;

        $display("PASS: R0 write protection");

        // TEST 5: Reset all registers
        @(negedge clk);
        reset = 1;

        @(posedge clk);
        #1;
        reset = 0;

        for (i = 0; i < 8; i = i + 1) begin
            read_addr_a = i;
            #1;

            if (read_data_a !== 0)
                $fatal(1, "FAIL: Reset R%0d", i);

            tests = tests + 1;
        end

        $display("PASS: Reset all registers");

        $display("--------------------------------");
        $display("TOTAL CHECKS: %0d", tests);
        $display("ALL EXTENDED TESTS PASSED!");
        $display("--------------------------------");

        $finish;

    end

endmodule
