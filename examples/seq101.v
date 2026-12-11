// '101' sequence detector with overlap, example for my_eda_skill
// Detects the bit sequence 1-0-1 on din. detected pulses high for
// one clock cycle when the sequence completes. Overlapping sequences
// are detected: 1-0-1-0-1 reports twice.
module seq101 (
    input  wire clk,
    input  wire rst_n,
    input  wire din,
    output reg  detected
);
    localparam [1:0] S0 = 2'd0; // seen nothing
    localparam [1:0] S1 = 2'd1; // seen 1
    localparam [1:0] S2 = 2'd2; // seen 10

    reg [1:0] state;
    reg [1:0] next_state;

    always @* begin
        case (state)
            S0: next_state = din ? S1 : S0;
            S1: next_state = din ? S1 : S2;
            S2: next_state = din ? S1 : S0;
            default: next_state = S0;
        endcase
    end

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state <= S0;
            detected <= 1'b0;
        end else begin
            state <= next_state;
            detected <= (state == S2) && din;
        end
    end
endmodule
