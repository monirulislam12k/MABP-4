`timescale 1ns/1ps

module flags_register_tb;

    reg clk, reset, flags_enable;
    reg z_in, c_in, n_in, v_in;

    wire z, c, n, v;
    integer errors = 0;

    flags_register uut (
        .clk(clk),
        .reset(reset),
        .flags_enable(flags_enable),
        .z_in(z_in),
        .c_in(c_in),
        .n_in(n_in),
        .v_in(v_in),
        .z(z),
        .c(c),
        .n(n),
        .v(v)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0;
        reset = 0;
        flags_enable = 0;
        z_in = 0;
        c_in = 0;
        n_in = 0;
        v_in = 0;

        // Test 1: Reset
        reset = 1;
        @(posedge clk);
        #1;
        if ({z,c,n,v} === 4'b0000)
            $display("PASS: Reset");
        else begin
            $display("FAIL: Reset");
            errors = errors + 1;
        end

        // Test 2: Flags update
        reset = 0;
        flags_enable = 1;
        {z_in,c_in,n_in,v_in} = 4'b1010;
        @(posedge clk);
        #1;
        if ({z,c,n,v} === 4'b1010)
            $display("PASS: Flags update");
        else begin
            $display("FAIL: Flags update");
            errors = errors + 1;
        end

        // Test 3: Hold
        flags_enable = 0;
        {z_in,c_in,n_in,v_in} = 4'b0101;
        @(posedge clk);
        #1;
        if ({z,c,n,v} === 4'b1010)
            $display("PASS: Flags hold");
        else begin
            $display("FAIL: Flags hold");
            errors = errors + 1;
        end

        // Test 4: Second update
        flags_enable = 1;
        {z_in,c_in,n_in,v_in} = 4'b0111;
        @(posedge clk);
        #1;
        if ({z,c,n,v} === 4'b0111)
            $display("PASS: Second flags update");
        else begin
            $display("FAIL: Second flags update");
            errors = errors + 1;
        end

        $display("------------------------------");
        $display("TOTAL TESTS: 4");
        $display("TOTAL ERRORS: %0d", errors);

        if (errors == 0)
            $display("ALL FLAGS REGISTER TESTS PASSED!");
        else
            $display("FLAGS REGISTER TESTS FAILED!");

        $finish;
    end

endmodule
