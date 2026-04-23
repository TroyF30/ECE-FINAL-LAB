// Timer: Mod-60 downcounter with synchronous load
module timer(
    input clk,
    input rst,
    input en,               //Enables or Disables clock
    input load,             //If load=1, load the counter with "load_value"
    input [5:0] load_value, //Value to load into counter register. Counter will then start counting from this value
    output reg [5:0] state  //6-bits to represent the highest number 59
);

    wire [5:0] next_val;
    wire [4:0] b;

    // Manual Decrement logic (Appendix 2 flip patterns)
    assign next_val[0] = state[0] ^ 1'b1;
    assign b[0]        = (~state[0]) & 1'b1;
    assign next_val[1] = state[1] ^ b[0];
    assign b[1]        = (~state[1]) & b[0];
    assign next_val[2] = state[2] ^ b[1];
    assign b[2]        = (~state[2]) & b[1];
    assign next_val[3] = state[3] ^ b[2];
    assign b[3]        = (~state[3]) & b[2];
    assign next_val[4] = state[4] ^ b[3];
    assign b[4]        = (~state[4]) & b[3];
    assign next_val[5] = state[5] ^ b[4];

    always @(posedge clk or posedge rst) begin
        if (rst) 
            state <= 6'd0;
        else if (load) 
            state <= load_value;
        else if (en) begin
            if (state != 6'd0)
                state <= next_val;
            // Holds at 0 if state is already 0
        end
    end
endmodule