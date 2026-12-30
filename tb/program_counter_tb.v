`timescale 1ns/1ps

module program_counter_tb;

    reg clk = 0;
    reg reset = 0;
    reg advance = 0;
    reg branch_taken = 0;
    reg signed [8:0] branch_offset = 0;

    wire [7:0] pc;

    integer errors = 0;

    program_counter uut (
        .clk(clk),
        .reset(reset),
        .advance(advance),
        .branch_taken(branch_taken),
        .branch_offset(branch_offset),
        .pc(pc)
    );

    always #5 clk = ~clk;

    task check_pc;
        input [7:0] expected;
        input [255:0] test_name;
        begin
            if (pc !== expected) begin
                $display("FAIL: %0s | Expected=%0d Actual=%0d",
                         test_name, expected, pc);
                errors = errors + 1;
            end
            else begin
                $display("PASS: %0s | PC=%0d", test_name, pc);
            end
        end
    endtask

    initial begin
        // Reset
        reset = 1;
        @(posedge clk); #1;
        check_pc(8'd0, "Reset");

        // Normal increment
        reset = 0;
        advance = 1;
        @(posedge clk); #1;
        check_pc(8'd1, "Increment");

        // Hold
        advance = 0;
        @(posedge clk); #1;
        check_pc(8'd1, "Hold");

        // Positive branch offset: PC + 1 + 3
        advance = 1;
        branch_taken = 1;
        branch_offset = 9'sd3;
        @(posedge clk); #1;
        check_pc(8'd5, "Positive Branch");

        // Negative branch offset: PC + 1 - 2
        branch_offset = -9'sd2;
        @(posedge clk); #1;
        check_pc(8'd4, "Negative Branch");

        // Branch disabled: normal increment
        branch_taken = 0;
        @(posedge clk); #1;
        check_pc(8'd5, "Branch Disabled");

        // 8-bit wraparound
        reset = 1;
        @(posedge clk); #1;
        reset = 0;
        advance = 1;
        repeat (255) begin
            @(posedge clk); #1;
        end
        check_pc(8'd255, "PC reaches 255");

        @(posedge clk); #1;
        check_pc(8'd0, "PC wraparound");

        $display("--------------------------------");
        if (errors == 0)
            $display("ALL PC TESTS PASSED!");
        else
            $display("PC TESTS FAILED: %0d errors", errors);

        $finish;
    end

endmodule
