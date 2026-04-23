//StopWatch: Modulo-60 Counter
module stopwatch(
    input clk,
    input rst,
    input en,
    output reg [5:0] state     //6-bits to represent the highest number 59
);
wire [5:0] next_val;
    wire [4:0] c; 

    // Manual Increment logic using bit-flip patterns (Lab 11 style)
    assign next_val[0] = state[0] ^ 1'b1;
    assign c[0]        = state[0] & 1'b1;
    assign next_val[1] = state[1] ^ c[0];
    assign c[1]        = state[1] & c[0];
    assign next_val[2] = state[2] ^ c[1];
    assign c[2]        = state[2] & c[1];
    assign next_val[3] = state[3] ^ c[2];
    assign c[3]        = state[3] & c[2];
    assign next_val[4] = state[4] ^ c[3];
    assign c[4]        = state[4] & c[3];
    assign next_val[5] = state[5] ^ c[4];

    always @(posedge clk or posedge rst) begin
        if (rst) 
            state <= 6'd0;
        else if (en) begin
            if (state == 6'd59) 
                state <= 6'd0;
            else 
                state <= next_val;
        end
        // Implicitly holds state if en=0
    end
   
endmodule




