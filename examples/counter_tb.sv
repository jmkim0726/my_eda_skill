// SystemVerilog testbench for counter_sv.sv, example for my_eda_skill
`timescale 1ns/1ps
module counter_tb_sv;
    logic       clk;
    logic       rst_n;
    logic       en;
    logic [3:0] count;
    int errors;

    counter_sv #(.WIDTH(4)) dut (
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
        $dumpfile("dump_sv.vcd");
        $dumpvars(0, counter_tb_sv);
        errors = 0;
        rst_n = 0;
        en = 0;
        #20;
        rst_n = 1;
        en = 1;
        #10;
        if (count !== 4'd1) begin
            $display("FAIL: after 1 cycle count=%0d, expected 1", count);
            errors++;
        end
        #40;
        if (count !== 4'd5) begin
            $display("FAIL: after 5 cycles count=%0d, expected 5", count);
            errors++;
        end
        en = 0;
        #20;
        if (count !== 4'd5) begin
            $display("FAIL: hold count=%0d, expected 5", count);
            errors++;
        end
        if (errors == 0)
            $display("PASS: SystemVerilog counter test passed");
        else
            $display("FAIL: SystemVerilog counter test failed with %0d errors", errors);
        $finish;
    end
endmodule
