`timescale 1ns/1ps

module alu_output_mux_tb;

    reg serial_mode;

    reg [3:0] parallel_result;
    reg parallel_z, parallel_c, parallel_n, parallel_v;

    reg [3:0] serial_result;
    reg serial_z, serial_c, serial_n, serial_v;

    wire [3:0] result;
    wire z, c, n, v;

    integer errors = 0;

    alu_output_mux uut (
        .serial_mode(serial_mode),
        .parallel_result(parallel_result),
        .parallel_z(parallel_z),
        .parallel_c(parallel_c),
        .parallel_n(parallel_n),
        .parallel_v(parallel_v),
        .serial_result(serial_result),
        .serial_z(serial_z),
        .serial_c(serial_c),
        .serial_n(serial_n),
        .serial_v(serial_v),
        .result(result),
        .z(z), .c(c), .n(n), .v(v)
    );

    initial begin
        parallel_result = 4'hA;
        {parallel_z, parallel_c, parallel_n, parallel_v} = 4'b1010;

        serial_result = 4'h5;
        {serial_z, serial_c, serial_n, serial_v} = 4'b0101;

        // Test 1: Parallel mode
        serial_mode = 0;
        #1;
        if ({result,z,c,n,v} === 8'hAA)
            $display("PASS: Parallel mode");
        else begin
            $display("FAIL: Parallel mode");
            errors = errors + 1;
        end

        // Test 2: Serial mode
        serial_mode = 1;
        #1;
        if ({result,z,c,n,v} === 8'h55)
            $display("PASS: Serial mode");
        else begin
            $display("FAIL: Serial mode");
            errors = errors + 1;
        end

        // Test 3: Switch back to Parallel
        serial_mode = 0;
        #1;
        if ({result,z,c,n,v} === 8'hAA)
            $display("PASS: Mode switching");
        else begin
            $display("FAIL: Mode switching");
            errors = errors + 1;
        end

        $display("------------------------------");
        $display("TOTAL TESTS: 3");
        $display("TOTAL ERRORS: %0d", errors);

        if (errors == 0)
            $display("ALL ALU OUTPUT MUX TESTS PASSED!");
        else
            $display("ALU OUTPUT MUX TESTS FAILED!");

        $finish;
    end

endmodule
