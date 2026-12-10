// Testbench for counter.v, example for my_eda_skill
`timescale 1ns/1ps
module counter_tb;
    reg       clk;
    reg       rst_n;
    reg       en;
    wire [3:0] count;
    integer errors;

    counter dut (
        .clk(clk),
        .rst_n(rst_n),
        .en(en),
        .count(count)
    );

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, counter_tb);
        errors = 0;
        rst_n = 0;
        en = 0;
        #20;
        rst_n = 1;
        en = 1;
        #10;
        if (count !== 4'd1) begin
            $display("FAIL: after 1 cycle count=%0d, expected 1", count);
            errors = errors + 1;
        end
        #40;
        if (count !== 4'd5) begin
            $display("FAIL: after 5 cycles count=%0d, expected 5", count);
            errors = errors + 1;
        end
        en = 0;
        #20;
        if (count !== 4'd5) begin
            $display("FAIL: hold count=%0d, expected 5", count);
            errors = errors + 1;
        end
        if (errors == 0)
            $display("PASS: counter test passed");
        else
            $display("FAIL: counter test failed with %0d errors", errors);
        $finish;
    end
endmodule
