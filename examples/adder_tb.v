// Self-checking testbench for adder.v, example for my_eda_skill
`timescale 1ns/1ps
module adder_tb;
    reg  [7:0] a;
    reg  [7:0] b;
    reg        cin;
    wire [7:0] sum;
    wire       cout;
    integer errors;

    adder dut (
        .a(a),
        .b(b),
        .cin(cin),
        .sum(sum),
        .cout(cout)
    );

    task check;
        input [7:0] exp_sum;
        input exp_cout;
        begin
            #10;
            if (sum !== exp_sum || cout !== exp_cout) begin
                $display("FAIL: a=%0d b=%0d cin=%0d -> sum=%0d cout=%0d, expected sum=%0d cout=%0d",
                         a, b, cin, sum, cout, exp_sum, exp_cout);
                errors = errors + 1;
            end
        end
    endtask

    initial begin
        errors = 0;
        a = 8'd0; b = 8'd0; cin = 1'b0;
        check(8'd0, 1'b0);          // 0 + 0
        a = 8'd15; b = 8'd27; cin = 1'b0;
        check(8'd42, 1'b0);         // 15 + 27 = 42
        a = 8'd100; b = 8'd55; cin = 1'b1;
        check(8'd156, 1'b0);        // 100 + 55 + 1 = 156
        a = 8'd200; b = 8'd100; cin = 1'b0;
        check(8'd44, 1'b1);         // 200 + 100 = 300, wraps to 44 with carry
        a = 8'd255; b = 8'd255; cin = 1'b1;
        check(8'd255, 1'b1);        // 255 + 255 + 1 = 511, wraps to 255 with carry
        if (errors == 0)
            $display("PASS: adder test passed");
        else
            $display("FAIL: adder test failed with %0d errors", errors);
        $finish;
    end
endmodule
