`timescale 1ns/1ps
module control_unit (
    input wire clk,
    input wire reset,

    input wire [3:0] opcode,
    input wire opcode_valid,
    input wire immediate_mode,

    input wire alu_done,
    input wire mem_done,
    input wire branch_taken,

    output reg ir_load,
    output reg pc_advance,
    output reg pc_branch,

    output reg alu_start,
    output reg mem_start,
    output reg mem_write,

    output reg reg_write,
    output reg [1:0] wb_select,

    output reg serial_mode,
    output reg halted
);

    // FSM states
    localparam FETCH       = 3'd0;
    localparam DECODE      = 3'd1;
    localparam EXECUTE     = 3'd2;
    localparam WAIT_SERIAL = 3'd3;
    localparam MEMORY      = 3'd4;
    localparam WRITEBACK   = 3'd5;
    localparam HALTED      = 3'd6;

    reg [2:0] state;
    reg [2:0] next_state;

    // Next-state logic
    always @(*) begin
        next_state = state;

        case (state)

            FETCH:
                next_state = DECODE;

            DECODE:
    if (!opcode_valid || opcode == 4'hA || opcode > 4'hB)
        next_state = HALTED;
    else
        next_state = EXECUTE;

            EXECUTE: begin
                case (opcode)

                    4'h0, 4'h1, 4'h2, 4'h3, 4'h8: begin
                        if (serial_mode)
                            next_state = WAIT_SERIAL;
                        else
                            next_state = WRITEBACK;
                    end

                    4'h5, 4'h6:
                        next_state = MEMORY;

                    4'h7, 4'h9, 4'hB:
                        next_state = WRITEBACK;

                    4'h4:
                        next_state = WRITEBACK;

                    default:
                        next_state = HALTED;

                endcase
            end

            WAIT_SERIAL:
                if (alu_done)
                    next_state = WRITEBACK;

            MEMORY:
                if (mem_done)
                    next_state = WRITEBACK;

            WRITEBACK:
                next_state = FETCH;

            HALTED:
                next_state = HALTED;

            default:
                next_state = HALTED;

        endcase
    end

    // State register and mode register
    always @(posedge clk) begin
        if (reset) begin
            state <= FETCH;
            serial_mode <= 1'b0;
        end
        else begin
            state <= next_state;

            if (state == WRITEBACK && opcode == 4'h9)
                serial_mode <= immediate_mode;
        end
    end

    // Output control signals
    always @(*) begin

        ir_load    = 1'b0;
        pc_advance = 1'b0;
        pc_branch  = 1'b0;

        alu_start  = 1'b0;
        mem_start  = 1'b0;
        mem_write  = 1'b0;

        reg_write  = 1'b0;
        wb_select  = 2'b00;

        halted     = (state == HALTED);

        case (state)

            FETCH: begin
                ir_load = 1'b1;
            end

            EXECUTE: begin
                case (opcode)

                    // ALU operations
                    4'h0, 4'h1, 4'h2, 4'h3, 4'h8: begin
                        alu_start = 1'b1;
                    end

                    // Immediate load
                    4'h4: begin
                        // Direct immediate writeback
                    end

                    // Load / Store
                    4'h5, 4'h6: begin
                        mem_start = 1'b1;
                        mem_write = (opcode == 4'h6);
                    end

                    // Branch, SETMODE and NOP
                    4'h7, 4'h9, 4'hB: begin
                        // PC updates only during WRITEBACK.
                    end                  

                    default: begin
                    end

                endcase
            end

            WRITEBACK: begin

                // ALU result
                if (opcode == 4'h0 ||
                    opcode == 4'h1 ||
                    opcode == 4'h2 ||
                    opcode == 4'h3 ||
                    opcode == 4'h8) begin

                    reg_write = 1'b1;
                    wb_select = 2'b00;
                end

                // Immediate result
                else if (opcode == 4'h4) begin
                    reg_write = 1'b1;
                    wb_select = 2'b10;
                end

                // Memory load result
                else if (opcode == 4'h5) begin
                    reg_write = 1'b1;
                    wb_select = 2'b01;
                end

                // Complete non-branch instructions
                pc_advance = 1'b1;
                pc_branch = (opcode == 4'h7) && branch_taken;

            end

            default: begin
            end

        endcase
    end

endmodule
