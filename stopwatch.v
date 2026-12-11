//StopWatch: Modulo-60 Counter
module stopwatch(
    input clk,
    input rst,
    input en,
    output [5:0] state     //6-bits to represent the highest number 59
);

    wire [5:0] count;
    wire [5:0] incremented;
    wire [5:0] next_count;
    
    wire carry_low;
    wire carry_high;
    wire at_limit;
    
    // Incrementer for lower 3 bits
    incrementer lower3(
        .A(count[2:0]),
        .en(en),
        .Y(incremented[2:0]),
        .carry(carry_low)
    );
    
    // Incrementer for upper 3 bits, only when lower 3 overflows
    incrementer upper3(
        .A(count[5:3]),
        .en(carry_low),
        .Y(incremented[5:3]),
        .carry(carry_high)
    );
    
    // Check if stopwatch is at 59
    assign at_limit = (count == 6'd59);

    // Reset to zero at 59, otherwise increment
    assign next_count = (en && at_limit) ? 6'd0 : incremented;
    
    genvar i;
    generate
        for (i = 0; i < 6; i = i + 1) begin : counter_bits
            dff count_ff(
                .D(next_count[i]),
                .clk(clk),
                .rst(rst),
                .Q(count[i]),
                .NotQ()
            );
        end
    endgenerate 

    assign state = count;
    
endmodule