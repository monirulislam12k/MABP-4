
`timescale 1ns/1ps

module control_unit_memory_tb;

    reg clk = 0;
    reg reset = 0;

    reg [3:0] opcode = 0;
    reg opcode_valid = 1;
    reg immediate_mode = 0;

    reg alu_done = 0;
    reg mem_done = 0;
    reg branch_taken = 0;

    wire ir_load, pc_advance, pc_branch;
    wire alu_start, mem_start, mem_write;
    wire reg_write;
    wire [1:0] wb_select;
    wire serial_mode, halted;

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

    task check;
        input condition;
        input [8*40-1:0] test_name;
        begin
            if (condition !== 1'b1) begin
                $display("FAIL: %0s", test_name);
                errors = errors + 1;
            end
            else begin
                $display("PASS: %0s", test_name);
            end
        end
    endtask

    initial begin

        // Reset
        reset = 1;
        tick;
        reset = 0;

        // LOAD instruction
        opcode = 4'h5;

        tick; // FETCH -> DECODE
        tick; // DECODE -> EXECUTE

        check(mem_start && !mem_write,
              "LOAD start");

        tick; // EXECUTE -> MEMORY

        check(!mem_start && !reg_write,
              "LOAD memory wait");

        tick;
        tick;

        check(!reg_write,
              "LOAD waits without mem_done");

        mem_done = 1;
        tick; // MEMORY -> WRITEBACK
        mem_done = 0;

        check(reg_write && wb_select == 2'b01,
              "LOAD writeback");

        check(pc_advance,
              "LOAD PC advance");

        tick; // WRITEBACK -> FETCH

        // STORE instruction
        opcode = 4'h6;

        tick; // FETCH -> DECODE
        tick; // DECODE -> EXECUTE

        check(mem_start && mem_write,
              "STORE start");

        tick; // EXECUTE -> MEMORY

        check(!reg_write,
              "STORE memory wait");

        tick;
        tick;

        check(!reg_write,
              "STORE waits without mem_done");

        mem_done = 1;
        tick; // MEMORY -> WRITEBACK
        mem_done = 0;

        check(!reg_write,
              "STORE no register write");

        check(pc_advance,
              "STORE PC advance");

        $display("--------------------------------");

        if (errors == 0)
            $display("ALL MEMORY CONTROL TESTS PASSED!");
        else
            $display("MEMORY CONTROL TESTS FAILED: %0d", errors);

        $finish;
    end

endmodule
