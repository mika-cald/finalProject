// Six-bit countdown timer with synchronous load and asynchronous reset.
module timer(
    input clk,
    input rst,
    input en,              // Enables counting without gating the clock.
    input load,            // Loads on each rising edge while high, even if paused.
    input [5:0] load_value,
    output [5:0] state     // Current countdown value.
);

    wire [5:0] decremented;
    wire [5:0] count_or_hold;
    wire [5:0] next_state;

    // Hold when paused or at zero so the counter cannot wrap from 0 to 63.
    assign count_or_hold = (en && state != 6'd0) ? decremented: state;
    // Loading takes priority over counting and holding.
    assign next_state = load ? load_value : count_or_hold;

    // Subtracting one flips bit 0. Each higher bit flips only when all
    // lower bits are zero and the borrow reaches that bit.
    assign decremented[0] = ~state[0];
    assign decremented[1]= state[1] ^ ~state[0];
    assign decremented[2]= state[2] ^ (~state[1] & ~state[0]);
    assign decremented[3] = state[3] ^ (~state[2] & ~state[1] & ~state[0]);
    assign decremented[4] = state[4] ^ (~state[3] & ~state[2] & ~state[1] & ~state[0]);
    assign decremented[5] = state[5] ^ (~state[4] & ~state[3] & ~state[2] & ~state[1] & ~state[0]);

    // One flip-flop per bit stores the next count on the rising clock edge.
    // Reset clears the register immediately, regardless of load or enable.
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
