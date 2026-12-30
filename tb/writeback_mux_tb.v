`timescale 1ns/1ps

module writeback_mux_tb;

    reg [1:0] wb_select;
    reg [3:0] alu_result;
    reg [3:0] memory_data;
    reg [3:0] immediate_data;

    wire [3:0] write_data;

    integer errors = 0;

    writeback_mux uut (
        .wb_select(wb_select),
        .alu_result(alu_result),
        .memory_data(memory_data),
        .immediate_data(immediate_data),
        .write_data(write_data)
    );

    initial begin
        alu_result = 4'hA;
        memory_data = 4'h5;
        immediate_data = 4'hC;

        // Test 1: ALU result
        wb_select = 2'b00;
        #1;
        if (write_data === 4'hA)
            $display("PASS: ALU result selection");
        else begin
            $display("FAIL: ALU result selection");
            errors = errors + 1;
        end

        // Test 2: Memory data
        wb_select = 2'b01;
        #1;
        if (write_data === 4'h5)
            $display("PASS: Memory data selection");
        else begin
            $display("FAIL: Memory data selection");
            errors = errors + 1;
        end

        // Test 3: Immediate data
        wb_select = 2'b10;
        #1;
        if (write_data === 4'hC)
            $display("PASS: Immediate data selection");
        else begin
            $display("FAIL: Immediate data selection");
            errors = errors + 1;
        end

        // Test 4: Reserved selection
        wb_select = 2'b11;
        #1;
        if (write_data === 4'h0)
            $display("PASS: Reserved selection");
        else begin
            $display("FAIL: Reserved selection");
            errors = errors + 1;
        end

        $display("------------------------------");
        $display("TOTAL TESTS: 4");
        $display("TOTAL ERRORS: %0d", errors);

        if (errors == 0)
            $display("ALL WRITEBACK MUX TESTS PASSED!");
        else
            $display("WRITEBACK MUX TESTS FAILED!");

        $finish;
    end

endmodule
