// Self-checking testbench for seq101.v, example for my_eda_skill
// Bits are driven on the falling clock edge and detected is sampled
// just after the rising edge, so there is no race with the DUT.
`timescale 1ns/1ps
module seq101_tb;
    reg  clk;
    reg  rst_n;
    reg  din;
    wire detected;
    integer errors;

    seq101 dut (
        .clk(clk),
        .rst_n(rst_n),
        .din(din),
        .detected(detected)
    );

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // Feed one bit, then check detected one cycle after the
    // rising edge that completes the sequence.
    task feed;
        input bit_in;
        input exp_detected;
        begin
            @(negedge clk);
            din = bit_in;
            @(posedge clk);
            #1;
            if (detected !== exp_detected) begin
                $display("FAIL: din=%0d -> detected=%0d, expected %0d",
                         bit_in, detected, exp_detected);
                errors = errors + 1;
            end
        end
    endtask

    initial begin
        errors = 0;
        rst_n = 0;
        din = 0;
        #20;
        rst_n = 1;

        // 1-0-1 : detect on the final 1
        feed(1'b1, 1'b0);
        feed(1'b0, 1'b0);
        feed(1'b1, 1'b1);
        // Overlap: the last 1 starts the next sequence, 0-1 completes it
        feed(1'b0, 1'b0);
        feed(1'b1, 1'b1);
        // 1-0-0 : no detect, then 1-0-1 again
        feed(1'b1, 1'b0);
        feed(1'b0, 1'b0);
        feed(1'b0, 1'b0);
        feed(1'b1, 1'b0);
        feed(1'b0, 1'b0);
        feed(1'b1, 1'b1);
        // Reset in the middle of a sequence clears the state
        feed(1'b1, 1'b0);
        feed(1'b0, 1'b0);
        @(negedge clk);
        rst_n = 0;
        @(negedge clk);
        rst_n = 1;
        feed(1'b1, 1'b0);

        if (errors == 0)
            $display("PASS: seq101 test passed");
        else
            $display("FAIL: seq101 test failed with %0d errors", errors);
        $finish;
    end
endmodule
