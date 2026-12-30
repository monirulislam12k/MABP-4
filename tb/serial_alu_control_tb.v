
`timescale 1ns/1ps

module serial_alu_control_tb;

    reg clk = 0;
    reg reset = 0;
    reg start = 0;
    reg [2:0] alu_sel = 3'b000;
    reg [3:0] a = 4'b0011;
    reg [3:0] b = 4'b0010;

    wire [3:0] result;
    wire carry_out, zero, negative, overflow;
    wire busy, done;

    integer processing_cycles;
    integer errors = 0;

    serial_alu dut (
        .clk(clk),
        .reset(reset),
        .start(start),
        .alu_sel(alu_sel),
        .a(a),
        .b(b),
        .result(result),
        .carry_out(carry_out),
        .zero(zero),
        .negative(negative),
        .overflow(overflow),
        .busy(busy),
        .done(done)
    );

    always #5 clk = ~clk;

    initial begin
        reset = 1;
        repeat (2) @(negedge clk);
        reset = 0;

        // Start operation
        @(negedge clk);
        start = 1;

        @(negedge clk);
        start = 0;

        processing_cycles = 0;

        // Count cycles while processing
      while (!done && processing_cycles < 6) begin
    @(posedge clk);
    processing_cycles = processing_cycles + 1;
    #1;
end
        if (processing_cycles == 4 && done && !busy) begin
            $display("PASS: Processing took exactly 4 cycles.");
        end else begin
            $display("FAIL: Processing cycles = %0d", processing_cycles);
            errors = errors + 1;
        end

        if (result !== 4'b0101) begin
            $display("FAIL: Expected 0101, got %b", result);
            errors = errors + 1;
        end

        if (errors == 0)
            $display("ALL CONTROL CYCLE TESTS PASSED!");
        else
            $display("CONTROL TEST ERRORS: %0d", errors);

        $finish;
    end

endmodule
