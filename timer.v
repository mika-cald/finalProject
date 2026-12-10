//Timer: Mod-60 downcounter with synchronous load
module timer(
    input clk,
    input rst,
    input en,               //Enables or Disables clock
    input load,             //If load=1, load the counter with "load_value"
    input [5:0] load_value, //Value to load into counter register. Counter will then start counting from this value
    output [5:0] state     //6-bits to represent the highest number 59
);

    wire [5:0] decremented;
    wire [5:0] count_or_hold;
    wire [5:0] next_state;

    assign count_or_hold = (en && state != 6'd0) ? decremented: state;
    assign next_state = load ? load_value : count_or_hold;

    assign decremented[0] = ~state[0];
    assign decremented[1]= state[1] ^ ~state[0];
    assign decremented[2]= state[2] ^ (~state[1] & ~state[0]);
    assign decremented[3] = state[3] ^ (~state[2] & ~state[1] & ~state[0]);
    assign decremented[4] = state[4] ^ (~state[3] & ~state[2] & ~state[1] & ~state[0]);
    assign decremented[5] = state[5] ^ (~state[4] & ~state[3] & ~state[2] & ~state[1] & ~state[0]);

    dff bit0 (
        .D(next_state[0]),
        .clk(clk),
        .rst(rst),
        .Q(state[0])
    );

    dff bit1 (
        .D(next_state[1]),
        .clk(clk),
        .rst(rst),
        .Q(state[1])
    );

    dff bit2 (
        .D(next_state[2]),
        .clk(clk),
        .rst(rst),
        .Q(state[2])
    );

    dff bit3 (
        .D(next_state[3]),
        .clk(clk),
        .rst(rst),
        .Q(state[3])
    );

    dff bit4 (
        .D(next_state[4]),
        .clk(clk),
        .rst(rst),
        .Q(state[4])
    );

    dff bit5 (
        .D(next_state[5]),
        .clk(clk),
        .rst(rst),
        .Q(state[5])
    );

endmodule