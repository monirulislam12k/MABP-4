`timescale 1ns/1ps

module instruction_memory (
    input wire [7:0] address,
    output wire [15:0] instruction
);

    reg [15:0] memory [0:255];

    integer i;

    initial begin
        for (i = 0; i < 256; i = i + 1)
            memory[i] = 16'h0000;

        // Register initialization
        memory[0]  = 16'h4205; // LDI R1, 5
        memory[1]  = 16'h4403; // LDI R2, 3

        // Parallel ALU operations
        memory[2]  = 16'h0650; // ADD R3, R1, R2
        memory[3]  = 16'h0851; // SUB R4, R1, R2
        memory[4]  = 16'h0A52; // AND R5, R1, R2
        memory[5]  = 16'h0C53; // OR  R6, R1, R2
        memory[6]  = 16'h0E54; // XOR R7, R1, R2
        memory[7]  = 16'h0645; // NOT R3, R1
        memory[8]  = 16'h0846; // SHL R4, R1
        memory[9]  = 16'h0A47; // SHR R5, R1

        // Immediate ALU operations
        memory[10] = 16'h1443; // ADDI R2, R1, 3
        memory[11] = 16'h2643; // ANDI R3, R1, 3
        memory[12] = 16'h3842; // ORI  R4, R1, 2
        memory[13] = 16'h8A43; // XORI R5, R1, 3

        // Serial mode operation
        memory[14] = 16'h9001; // SETMODE SERIAL
        memory[15] = 16'h0651; // SUB R3, R1, R2

        // Return to parallel mode
        memory[16] = 16'h9000; // SETMODE PARALLEL

        // Data memory operations
        memory[17] = 16'h4403; // LDI R2, 3
        memory[18] = 16'h6280; // ST R1, [R2+0]
        memory[19] = 16'h5C80; // LD R6, [R2+0]

        // Branch condition test
        memory[20] = 16'h0651; // SUB R3, R1, R2 (5-3)
        memory[21] = 16'h7201; // BR Z, +1 (not taken)
        memory[22] = 16'h0000; // NOP
        memory[23] = 16'h0651; // SUB R3, R1, R2
        memory[24] = 16'hA000; // HALT
    end

    assign instruction = memory[address];

endmodule
