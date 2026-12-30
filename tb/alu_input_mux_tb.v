`timescale 1ns/1ps

module alu_input_mux_tb;

    reg immediate_select;
    reg [3:0] register_data_a;
    reg [3:0] register_data_b;
    reg [3:0] immediate_data;

    wire [3:0] alu_a;
    wire [3:0] alu_b;

    integer errors = 0;

    alu_input_mux uut (
        .immediate_select(immediate_select),
        .register_data_a(register_data_a),
        .register_data_b(register_data_b),
        .immediate_data(immediate_data),
        .alu_a(alu_a),
        .alu_b(alu_b)
    );

    initial begin
        register_data_a = 4'h3;
        register_data_b = 4'h5;
        immediate_data = 4'hC;

        // Test 1: R-format operands
        immediate_select = 1'b0;
        #1;
        if (alu_a === 4'h3 && alu_b === 4'h5)
            $display("PASS: Register operands");
        else begin
            $display("FAIL: Register operands");
            errors = errors + 1;
        end

        // Test 2: Immediate operands
        immediate_select = 1'b1;
        #1;
        if (alu_a === 4'h3 && alu_b === 4'hC)
            $display("PASS: Immediate operand");
        else begin
            $display("FAIL: Immediate operand");
            errors = errors + 1;
        end

        // Test 3: Register A remains unchanged
        register_data_a = 4'h9;
        #1;
        if (alu_a === 4'h9 && alu_b === 4'hC)
            $display("PASS: Operand A tracking");
        else begin
            $display("FAIL: Operand A tracking");
            errors = errors + 1;
        end

        // Test 4: Switch back to register mode
        immediate_select = 1'b0;
        #1;
        if (alu_a === 4'h9 && alu_b === 4'h5)
            $display("PASS: Mode switching");
        else begin
            $display("FAIL: Mode switching");
            errors = errors + 1;
        end

        $display("------------------------------");
        $display("TOTAL TESTS: 4");
        $display("TOTAL ERRORS: %0d", errors);

        if (errors == 0)
            $display("ALL ALU INPUT MUX TESTS PASSED!");
        else
            $display("ALU INPUT MUX TESTS FAILED!");

        $finish;
    end

endmodule
