`timescale 1ns/1ps

module mabp4_top (
    input wire clk,
    input wire reset,
    output wire halted,
    output wire [7:0] pc,
    output wire serial_mode
);

    // =====================================================
    // Instruction fetch and decode
    // =====================================================

    wire [15:0] instruction;
    wire [15:0] instruction_out;

    wire ir_load;
    wire serial_done;
    wire branch_taken;

    wire [3:0] opcode;
    wire [2:0] rd, rs1, rs2, func;
    wire [5:0] immediate;
    wire [2:0] condition;
    wire signed [8:0] branch_offset;
    wire decoder_opcode_valid;

    instruction_memory imem (
        .address(pc),
        .instruction(instruction)
    );

    instruction_register ir (
        .clk(clk),
        .reset(reset),
        .load(ir_load),
        .instruction_in(instruction),
        .instruction_out(instruction_out)
    );

    instruction_decoder decoder (
        .instruction(instruction_out),
        .opcode(opcode),
        .rd(rd),
        .rs1(rs1),
        .rs2(rs2),
        .func(func),
        .immediate(immediate),
        .condition(condition),
        .branch_offset(branch_offset),
        .opcode_valid(decoder_opcode_valid)
    );

    // =====================================================
    // Instruction format validation
    // =====================================================

    reg format_valid;

    always @(*) begin
        format_valid = 1'b1;

        case (opcode)

            // R-format
            4'h0: begin
                if (func == 3'b101 && rs2 != 3'b000)
                    format_valid = 1'b0;
            end

            // Immediate ALU operations
            4'h1, 4'h2, 4'h3, 4'h8: begin
                if (immediate[5:4] != 2'b00)
                    format_valid = 1'b0;
            end

            // LDI
            4'h4: begin
                if (rs1 != 3'b000 ||
                    immediate[5:4] != 2'b00)
                    format_valid = 1'b0;
            end

            // LD / ST
            4'h5, 4'h6: begin
                if (immediate[5:4] != 2'b00)
                    format_valid = 1'b0;
            end

            // Branch
            4'h7: begin
                if (condition == 3'b111)
                    format_valid = 1'b0;
            end

            // SETMODE
            4'h9: begin
                if (rd != 3'b000 ||
                    rs1 != 3'b000 ||
                    immediate[5:1] != 5'b00000)
                    format_valid = 1'b0;
            end

            // HALT / NOP
            4'hA, 4'hB: begin
                if (rd != 3'b000 ||
                    rs1 != 3'b000 ||
                    rs2 != 3'b000 ||
                    func != 3'b000)
                    format_valid = 1'b0;
            end

            default:
                format_valid = 1'b0;

        endcase
    end

    wire instruction_valid =
        decoder_opcode_valid && format_valid;

    // =====================================================
    // Control Unit
    // =====================================================

    wire pc_advance;
    wire pc_branch;

    wire alu_start;
    wire mem_start;
    wire mem_write;

    wire reg_write;
    wire [1:0] wb_select;

    wire mem_done;

    control_unit cu (
        .clk(clk),
        .reset(reset),
        .opcode(opcode),
        .opcode_valid(instruction_valid),
        .immediate_mode(immediate[0]),
        .alu_done(serial_done),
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

    // =====================================================
    // Program Counter
    // =====================================================

    program_counter pc_unit (
        .clk(clk),
        .reset(reset),
        .advance(pc_advance),
        .branch_taken(pc_branch),
        .branch_offset(branch_offset),
        .pc(pc)
    );

    // =====================================================
    // Register File
    // =====================================================

    wire [2:0] read_addr_b;
    wire [3:0] register_data_a;
    wire [3:0] register_data_b;

    assign read_addr_b =
        (opcode == 4'h6) ? rd : rs2;

    wire [3:0] writeback_data;

    register_file rf (
        .clk(clk),
        .reset(reset),
        .read_addr_a(rs1),
        .read_addr_b(read_addr_b),
        .write_addr(rd),
        .write_data(writeback_data),
        .write_enable(reg_write),
        .read_data_a(register_data_a),
        .read_data_b(register_data_b)
    );

    // =====================================================
    // ALU Control and Input MUX
    // =====================================================

    wire [2:0] alu_sel;

    alu_control alu_ctrl (
        .opcode(opcode),
        .func(func),
        .alu_sel(alu_sel),
        .alu_operation_valid()
    );

    wire [3:0] alu_a;
    wire [3:0] alu_b;

    wire immediate_select;

    assign immediate_select =
        (opcode == 4'h1 ||
         opcode == 4'h2 ||
         opcode == 4'h3 ||
         opcode == 4'h8);

    alu_input_mux alu_in_mux (
        .immediate_select(immediate_select),
        .register_data_a(register_data_a),
        .register_data_b(register_data_b),
        .immediate_data(immediate[3:0]),
        .alu_a(alu_a),
        .alu_b(alu_b)
    );

    // =====================================================
    // Parallel ALU
    // =====================================================

    wire [3:0] parallel_result;
    wire parallel_z, parallel_c;
    wire parallel_n, parallel_v;

    parallel_alu parallel_unit (
        .a(alu_a),
        .b(alu_b),
        .alu_sel(alu_sel),
        .result(parallel_result),
        .z(parallel_z),
        .c(parallel_c),
        .n(parallel_n),
        .v(parallel_v)
    );

    // =====================================================
    // Serial ALU
    // =====================================================

    wire [3:0] serial_result;
    wire serial_c, serial_z;
    wire serial_n, serial_v;

    serial_alu serial_unit (
        .clk(clk),
        .reset(reset),
        .start(alu_start && serial_mode),
        .alu_sel(alu_sel),
        .a(alu_a),
        .b(alu_b),
        .result(serial_result),
        .carry_out(serial_c),
        .zero(serial_z),
        .negative(serial_n),
        .overflow(serial_v),
        .busy(),
        .done(serial_done)
    );

    // =====================================================
    // ALU Output MUX
    // =====================================================

    wire [3:0] alu_result;
    wire alu_z, alu_c, alu_n, alu_v;

    alu_output_mux alu_out_mux (
        .serial_mode(serial_mode),

        .parallel_result(parallel_result),
        .parallel_z(parallel_z),
        .parallel_c(parallel_c),
        .parallel_n(parallel_n),
        .parallel_v(parallel_v),

        .serial_result(serial_result),
        .serial_z(serial_z),
        .serial_c(serial_c),
        .serial_n(serial_n),
        .serial_v(serial_v),

        .result(alu_result),
        .z(alu_z),
        .c(alu_c),
        .n(alu_n),
        .v(alu_v)
    );

    // =====================================================
    // Flags Register
    // =====================================================

    wire flags_enable;

    assign flags_enable =
        reg_write &&
        (opcode == 4'h0 ||
         opcode == 4'h1 ||
         opcode == 4'h2 ||
         opcode == 4'h3 ||
         opcode == 4'h8);

    wire flag_z, flag_c, flag_n, flag_v;

    flags_register flags (
        .clk(clk),
        .reset(reset),
        .flags_enable(flags_enable),
        .z_in(alu_z),
        .c_in(alu_c),
        .n_in(alu_n),
        .v_in(alu_v),
        .z(flag_z),
        .c(flag_c),
        .n(flag_n),
        .v(flag_v)
    );

    // =====================================================
    // Branch Condition Unit
    // =====================================================


    branch_condition_unit branch_unit (
        .condition(condition),
        .z(flag_z),
        .c(flag_c),
        .n(flag_n),
        .v(flag_v),
        .branch_taken(branch_taken),
        .condition_valid()
    );

    // =====================================================
    // Address Generation Unit
    // =====================================================

    wire [3:0] effective_address;

    address_generation_unit agu (
        .base_address(register_data_a),
        .immediate(immediate[3:0]),
        .effective_address(effective_address)
    );

    // =====================================================
    // Data Memory
    // =====================================================

    wire [3:0] memory_data;

    assign mem_done = 1'b1;

    data_memory dmem (
        .clk(clk),
        .reset(reset),
        .mem_write(mem_write && mem_start),
        .address(effective_address),
        .write_data(register_data_b),
        .read_data(memory_data)
    );

    // =====================================================
    // Writeback MUX
    // =====================================================

    writeback_mux wb_mux (
        .wb_select(wb_select),
        .alu_result(alu_result),
        .memory_data(memory_data),
        .immediate_data(immediate[3:0]),
        .write_data(writeback_data)
    );

endmodule
