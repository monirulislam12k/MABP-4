
`timescale 1ns/1ps

module control_unit_tb;

    reg clk = 0;
    reg reset = 0;

    reg [3:0] opcode = 0;
    reg opcode_valid = 1;
    reg immediate_mode = 0;

    reg alu_done = 0;
    reg mem_done = 0;
    reg branch_taken = 0;

    wire ir_load;
    wire pc_advance;
    wire pc_branch;
    wire alu_start;
    wire mem_start;
    wire mem_write;
    wire reg_write;
    wire [1:0] wb_select;
    wire serial_mode;
    wire halted;

    integer errors = 0;

    control_unit uut (
        .clk(clk),
        .reset(reset),
        .opcode(opcode),
        .opcode_valid(opcode_valid),
        .immediate_mode(immediate_mode),
        .alu_done(alu_done),
        .mem_done(mem_done),
        .branch_taken(branch_taken),
        .ir_load(ir_load),
        .pc_advance(pc_advance),
        .pc_branch(pc_branch),
        .alu_start(alu_start),
        .mem_start(mem_start),
        .mem_write(mem_write),
        .reg_write(reg_write),
        .wb_select(wb_select),
        .serial_mode(serial_mode),
        .halted(halted)
    );

    always #5 clk = ~clk;

    task tick;
        begin
            @(posedge clk);
            #1;
        end
    endtask

    initial begin

        // RESET
        reset = 1;
        tick;
        reset = 0;

        if (ir_load !== 1'b1) begin
            $display("FAIL: FETCH");
            errors = errors + 1;
        end
        else $display("PASS: FETCH");

        // PARALLEL ADD
        opcode = 4'h0;

        tick; // FETCH -> DECODE
        tick; // DECODE -> EXECUTE

        if (alu_start !== 1'b1) begin
            $display("FAIL: Parallel ALU start");
            errors = errors + 1;
        end
        else $display("PASS: Parallel ALU start");

        tick; // EXECUTE -> WRITEBACK

        if (reg_write !== 1'b1 || wb_select !== 2'b00) begin
            $display("FAIL: ALU writeback");
            errors = errors + 1;
        end
        else $display("PASS: ALU writeback");

        tick; // WRITEBACK -> FETCH

        // SETMODE SERIAL
        opcode = 4'h9;
        immediate_mode = 1'b1;

        tick; // FETCH -> DECODE
        tick; // DECODE -> EXECUTE
        tick; // EXECUTE -> WRITEBACK
        tick; // WRITEBACK -> FETCH, mode updates

        if (serial_mode !== 1'b1) begin
            $display("FAIL: SETMODE Serial");
            errors = errors + 1;
        end
        else $display("PASS: SETMODE Serial");

        // SERIAL ADD
        opcode = 4'h0;
        alu_done = 0;

        tick; // FETCH -> DECODE
        tick; // DECODE -> EXECUTE

        if (alu_start !== 1'b1) begin
            $display("FAIL: Serial ALU start");
            errors = errors + 1;
        end
        else $display("PASS: Serial ALU start");

        tick; // EXECUTE -> WAIT_SERIAL

        if (reg_write !== 1'b0) begin
            $display("FAIL: Serial wait");
            errors = errors + 1;
        end
        else $display("PASS: Serial wait");

        alu_done = 1;
        tick; // WAIT_SERIAL -> WRITEBACK

        if (reg_write !== 1'b1) begin
            $display("FAIL: Serial completion");
            errors = errors + 1;
        end
        else $display("PASS: Serial completion");

        alu_done = 0;
        tick; // WRITEBACK -> FETCH

        // HALT
        opcode = 4'hA;

        tick; // FETCH -> DECODE
        tick; // DECODE -> HALTED

        if (halted !== 1'b1) begin
            $display("FAIL: HALT");
            errors = errors + 1;
        end
        else $display("PASS: HALT");

        $display("--------------------------------");

        if (errors == 0)
            $display("CONTROL UNIT TESTS PASSED!");
        else
            $display("CONTROL UNIT TESTS FAILED: %0d", errors);

        $finish;
    end

endmodule
