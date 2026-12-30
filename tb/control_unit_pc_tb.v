
`timescale 1ns/1ps

module control_unit_pc_tb;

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

    task check_pc;
        input expected_advance;
        input expected_branch;
        input [8*32-1:0] test_name;
        begin
            if (pc_advance !== expected_advance ||
                pc_branch !== expected_branch) begin
                $display("FAIL: %0s | advance=%b branch=%b",
                         test_name, pc_advance, pc_branch);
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

        // Normal parallel ALU instruction
        opcode = 4'h0;
        tick;
        tick;
        check_pc(0, 0, "ALU EXECUTE");
        tick;
        check_pc(1, 0, "ALU WRITEBACK");
        tick;

        // Branch taken
        opcode = 4'h7;
        branch_taken = 1;
        tick;
        tick;
        check_pc(0, 0, "BRANCH EXECUTE");
        tick;
        check_pc(1, 1, "BRANCH TAKEN WRITEBACK");
        tick;

        // Branch not taken
        branch_taken = 0;
        tick;
        tick;
        tick;
        check_pc(1, 0, "BRANCH NOT TAKEN");

        tick;

        // SETMODE
        opcode = 4'h9;
        immediate_mode = 0;
        tick;
        tick;
        tick;
        check_pc(1, 0, "SETMODE WRITEBACK");

        tick;

        // NOP
        opcode = 4'hB;
        tick;
        tick;
        tick;
        check_pc(1, 0, "NOP WRITEBACK");

        $display("--------------------------------");

        if (errors == 0)
            $display("ALL PC CONTROL TESTS PASSED!");
        else
            $display("PC CONTROL TESTS FAILED: %0d", errors);

        $finish;
    end

endmodule
