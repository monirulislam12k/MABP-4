`timescale 1ns/1ps

module address_generation_unit_tb;

    reg [3:0] base_address;
    reg [3:0] immediate;
    wire [3:0] effective_address;

    integer errors = 0;
    integer i, j;

    address_generation_unit uut (
        .base_address(base_address),
        .immediate(immediate),
        .effective_address(effective_address)
    );

    initial begin
        for (i = 0; i < 16; i = i + 1) begin
            for (j = 0; j < 16; j = j + 1) begin
                base_address = i;
                immediate = j;
                #1;

                if (effective_address !== ((i + j) % 16)) begin
                    errors = errors + 1;
                    $display("FAIL: base=%0d imm=%0d result=%0d",
                             i, j, effective_address);
                end
            end
        end

        $display("------------------------------");
        $display("TOTAL TESTS: 256");
        $display("TOTAL ERRORS: %0d", errors);

        if (errors == 0)
            $display("ALL AGU TESTS PASSED!");
        else
            $display("AGU TESTS FAILED!");

        $finish;
    end

endmodule
