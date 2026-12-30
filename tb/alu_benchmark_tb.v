`timescale 1ns/1ps

module alu_benchmark_tb;

    reg clk = 0;
    reg reset = 1;
    reg start = 0;

    reg [3:0] a_in = 0;
    reg [3:0] b_in = 0;
    reg [2:0] alu_sel_in = 0;

    wire [3:0] p_result, s_result;
    wire p_z, p_c, p_n, p_v;
    wire s_z, s_c, s_n, s_v;
    wire p_busy, p_done, s_busy, s_done;

    integer op, a, b;
    integer errors = 0;
    integer tests = 0;
    integer p_cycles, s_cycles, timeout;
    reg p_seen, s_seen;

    reg [3:0] expected_result;
    reg expected_z, expected_c, expected_n, expected_v;

    always #5 clk = ~clk;

    parallel_alu_bench parallel_dut (
        .clk(clk), .reset(reset), .start(start),
        .a_in(a_in), .b_in(b_in), .alu_sel_in(alu_sel_in),
        .result_out(p_result),
        .z_out(p_z), .c_out(p_c), .n_out(p_n), .v_out(p_v),
        .busy(p_busy), .done(p_done)
    );

    serial_alu_bench serial_dut (
        .clk(clk), .reset(reset), .start(start),
        .a_in(a_in), .b_in(b_in), .alu_sel_in(alu_sel_in),
        .result_out(s_result),
        .z_out(s_z), .c_out(s_c), .n_out(s_n), .v_out(s_v),
        .busy(s_busy), .done(s_done)
    );

    task calculate_expected;
        input [3:0] x, y;
        input [2:0] sel;
        reg [4:0] temp;
        begin
            expected_result = 0;
            expected_c = 0;
            expected_v = 0;

            case (sel)
                3'b000: begin
                    temp = {1'b0,x} + {1'b0,y};
                    expected_result = temp[3:0];
                    expected_c = temp[4];
                    expected_v = (~(x[3]^y[3])) & (x[3]^temp[3]);
                end
                3'b001: begin
                    expected_result = x-y;
                    expected_c = (x>=y);
                    expected_v = (x[3]^y[3]) & (x[3]^expected_result[3]);
                end
                3'b010: expected_result = x & y;
                3'b011: expected_result = x | y;
                3'b100: expected_result = x ^ y;
                3'b101: expected_result = ~x;
                3'b110: begin
                    expected_result = {x[2:0],1'b0};
                    expected_c = x[3];
                end
                3'b111: begin
                    expected_result = {1'b0,x[3:1]};
                    expected_c = x[0];
                end
            endcase

            expected_z = (expected_result == 0);
            expected_n = expected_result[3];
        end
    endtask

    initial begin
        repeat (2) @(posedge clk);
        #1 reset = 0;

        for (op=0; op<8; op=op+1) begin
            for (a=0; a<16; a=a+1) begin
                for (b=0; b<16; b=b+1) begin

                    @(negedge clk);
                    a_in = a;
                    b_in = b;
                    alu_sel_in = op;
                    start = 1;

                    @(posedge clk);
                    #1 start = 0;

                    p_cycles = 0;
                    s_cycles = 0;
                    p_seen = 0;
                    s_seen = 0;
                    timeout = 0;

                    while ((!p_seen || !s_seen) && timeout < 8) begin
                        @(posedge clk);
                        #1;
                        timeout = timeout + 1;

                        if (!p_seen) begin
                            p_cycles = p_cycles + 1;
                            if (p_done) p_seen = 1;
                        end

                        if (!s_seen) begin
                            s_cycles = s_cycles + 1;
                            if (s_done) s_seen = 1;
                        end
                    end

                    calculate_expected(a,b,op);
                    tests = tests + 1;

                    if (!p_seen || !s_seen) begin
                        errors = errors + 1;
                        $display("TIMEOUT op=%0d A=%0d B=%0d",op,a,b);
                    end
                    else begin
                        if (p_result !== expected_result ||
                            p_z !== expected_z || p_c !== expected_c ||
                            p_n !== expected_n || p_v !== expected_v) begin
                            errors = errors + 1;
                            $display("PARALLEL ERROR op=%0d A=%0d B=%0d",op,a,b);
                        end

                        if (s_result !== expected_result ||
                            s_z !== expected_z || s_c !== expected_c ||
                            s_n !== expected_n || s_v !== expected_v) begin
                            errors = errors + 1;
                            $display("SERIAL ERROR op=%0d A=%0d B=%0d",op,a,b);
                        end

                        if (p_cycles != 1 || s_cycles != 4) begin
                            errors = errors + 1;
                            $display("LATENCY ERROR P=%0d S=%0d",p_cycles,s_cycles);
                        end
                    end
                end
            end
        end

        $display("--------------------------------");
        $display("TOTAL TESTS: %0d",tests);
        $display("TOTAL ERRORS: %0d",errors);

        if (errors == 0)
            $display("ALL BENCHMARK TESTS PASSED!");
        else
            $display("BENCHMARK TESTS FAILED!");

        $finish;
    end

endmodule
