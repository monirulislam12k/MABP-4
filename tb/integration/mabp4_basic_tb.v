`timescale 1ns/1ps

module mabp4_basic_tb;

    initial begin
        $dumpfile("sim/mabp4_basic_wave.vcd");
        $dumpvars(0, mabp4_basic_tb);
    end


    reg clk;
    reg reset;

    wire halted;
    wire [7:0] pc;
    wire serial_mode;

    integer errors;

    mabp4_top dut (
        .clk(clk),
        .reset(reset),
        .halted(halted),
        .pc(pc),
        .serial_mode(serial_mode)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0;
        reset = 1;
        errors = 0;

        // Program:
        // 0: LDI R1, 3
        // 1: LDI R2, 4
        // 2: ADD R3, R1, R2
        // 3: HALT

        dut.imem.memory[0] = 16'h4203;
        dut.imem.memory[1] = 16'h4404;
        dut.imem.memory[2] = 16'h0650;
        dut.imem.memory[3] = 16'hA000;

        repeat (2) @(posedge clk);
        #1 reset = 0;


        wait (halted == 1'b1);
        #1;

// Capture final HALTED state
$fdisplay(trace_file,
  "%0t,%0d,%0d,%04h,%h,%b,%b,%0d,%0d,%0d,%0d,%b,%b,%0d,%b,%b,%0d,%0d,%0d,%b,%b,%b,%b,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d",
  $time,
  pc,
  dut.cu.state,
  dut.ir.instruction_out,
  dut.opcode,
  serial_mode,
  halted,
  dut.alu_a,
  dut.alu_b,
  dut.alu_sel,
  dut.alu_result,
  dut.alu_start,
  dut.reg_write,
  dut.writeback_data,
  dut.mem_start,
  dut.mem_write,
  dut.wb_select,
  dut.effective_address,
  dut.memory_data,
  dut.flag_z,
  dut.flag_c,
  dut.flag_n,
  dut.flag_v,
  dut.rf.registers[0],
  dut.rf.registers[1],
  dut.rf.registers[2],
  dut.rf.registers[3],
  dut.rf.registers[4],
  dut.rf.registers[5],
  dut.rf.registers[6],
  dut.rf.registers[7]
);

        $display("===== BASIC PROCESSOR TEST =====");
        $display("R1 = %0d", dut.rf.registers[1]);
        $display("R2 = %0d", dut.rf.registers[2]);
        $display("R3 = %0d", dut.rf.registers[3]);
        $display("PC = %0d", pc);
        $display("HALTED = %b", halted);

        if (dut.rf.registers[1] !== 4'd3) begin
            $display("FAIL: R1 expected 3");
            errors = errors + 1;
        end else
            $display("PASS: LDI R1");

        if (dut.rf.registers[2] !== 4'd4) begin
            $display("FAIL: R2 expected 4");
            errors = errors + 1;
        end else
            $display("PASS: LDI R2");

        if (dut.rf.registers[3] !== 4'd7) begin
            $display("FAIL: R3 expected 7");
            errors = errors + 1;
        end else
            $display("PASS: ADD R3");

        if (halted !== 1'b1) begin
            $display("FAIL: HALT");
            errors = errors + 1;
        end else
            $display("PASS: HALT");

        $display("------------------------------");
        $display("TOTAL ERRORS: %0d", errors);

        if (errors == 0)
            $display("BASIC PROCESSOR TEST PASSED!");
        else
            $display("BASIC PROCESSOR TEST FAILED!");

        $fclose(trace_file);

        $finish;
    end

    // MABP-4 structured simulation trace
    integer trace_file;

    initial begin
        trace_file = $fopen("sim/mabp4_trace.csv", "w");

$fdisplay(trace_file,
"time_ps,pc,state,instruction,opcode,serial_mode,halted,alu_a,alu_b,alu_sel,alu_result,alu_start,reg_write,writeback_data,mem_start,mem_write,wb_select,effective_address,memory_data,flag_z,flag_c,flag_n,flag_v,R0,R1,R2,R3,R4,R5,R6,R7");
    end

    always @(negedge clk) begin
        if (!reset && trace_file != 0) begin
$fdisplay(trace_file,
  "%0t,%0d,%0d,%04h,%h,%b,%b,%0d,%0d,%0d,%0d,%b,%b,%0d,%b,%b,%0d,%0d,%0d,%b,%b,%b,%b,%0d,%0d,%0d,%0d,%0d,%0d,%0d,%0d",
  $time,
  pc,
  dut.cu.state,
  dut.ir.instruction_out,
  dut.opcode,
  serial_mode,
  halted,
  dut.alu_a,
  dut.alu_b,
  dut.alu_sel,
  dut.alu_result,
  dut.alu_start,
  dut.reg_write,
  dut.writeback_data,
  dut.mem_start,
  dut.mem_write,
  dut.wb_select,
  dut.effective_address,
  dut.memory_data,
  dut.flag_z,
  dut.flag_c,
  dut.flag_n,
  dut.flag_v,
  dut.rf.registers[0],
  dut.rf.registers[1],
  dut.rf.registers[2],
  dut.rf.registers[3],
  dut.rf.registers[4],
  dut.rf.registers[5],
  dut.rf.registers[6],
  dut.rf.registers[7]
);
        end
    end

    initial begin
        #5000;
        $display("FAIL: TEST TIMEOUT");
        $finish;
    end

endmodule
