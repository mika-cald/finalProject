# ECE230L Final Project

We built a stopwatch and countdown timer in Verilog for the Basys FPGA board. The stopwatch counts from 0 to 59 and wraps to zero. The timer loads a starting value from the switches and counts down to zero. The two counters keep separate values and share a seven-segment display.

## Tim Palacios Summary:

I built the six-bit countdown timer and connected it to the top-level design. I learned how to use XOR gates and binary borrow logic to subtract one without the Verilog subtraction operator. I also learned to separate the logic that chooses the next count from the flip-flops that store it. This let me make load take priority over counting, pause without stopping the clock, and hold at zero instead of wrapping to 63.

## Mika Calderon Summary:

For this final project, my focus was on completing the stopwatch. As suggested in the handout, I used Lab 11's module-6 as a base for my stopwatch. My first few changes focused on changing the limit number to 59, instead of 5 which it was at before. This required changing the number of bits that were used and needing a second incrementer for the top and lower 3 bits. Since the final project files included a divided clock, I did not need the code in the original module that provided a divided clock as an output.

## Why did we design the reset this way?

We followed the assignment’s shared reset design. The center button sends the same reset signal to both counters, so pressing it clears both to zero regardless of the selected mode. The counters use asynchronous reset, so they clear without waiting for a rising clock edge.

The handout lists user interface enhancements as a bonus category. One idea we considered was using the mode switch to route the reset button only to the selected counter. Two mode-controlled gates would act as a one-to-two demultiplexer for the reset signal. That would let someone reset the timer without clearing the stopwatch, or reset the stopwatch without losing the timer’s remaining count.