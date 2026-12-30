
`timescale 1ns/1ps

module control_unit_invalid_tb;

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

        reset = 1;
        tick;
        reset = 0;

        // Reserved opcode C
        opcode = 4'hC;

        tick; // FETCH -> DECODE

        check(!halted, "Reserved opcode decode");

        tick; // DECODE -> HALTED

        check(halted, "Reserved opcode halts");

        check(!alu_start && !mem_start &&
              !reg_write && !mem_write,
              "Reserved opcode no operation");

        check(!pc_advance && !pc_branch,
              "Reserved opcode no PC advance");

        // Reset and test invalid opcode flag
        reset = 1;
        tick;
        reset = 0;

        opcode = 4'h0;
        opcode_valid = 0;

        tick; // FETCH -> DECODE
        tick; // DECODE -> HALTED

        check(halted, "Invalid opcode flag halts");

        check(!alu_start && !mem_start &&
              !reg_write && !mem_write,
              "Invalid opcode no operation");

        $display("--------------------------------");

        if (errors == 0)
            $display("ALL INVALID OPCODE TESTS PASSED!");
        else
            $display("INVALID OPCODE TESTS FAILED: %0d", errors);

        $finish;
    end

endmodule
