// Testbench for D Flip-Flop
`timescale 1ns/1ps

module testbench_5065b887e85e03ef;

    // Testbench signals
    reg clk;
    reg reset;
    reg d;
    wire q;

    // Instantiate the D Flip-Flop
    d_flipflop uut (
        .clk(clk),
        .reset(reset),
        .d(d),
        .q(q)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10ns period
    end

    // Test sequence
    initial begin
        $display("Time\tCLK\tRESET\tD\tQ");
        $monitor("%0t\t%b\t%b\t%b\t%b", $time, clk, reset, d, q);

        // Initialize
        reset = 1;
        d = 0;
        #10;

        // Release reset
        reset = 0;
        #10;

        // Test data input
        d = 1;
        #20;

        d = 0;
        #20;

        d = 1;
        #20;

        d = 0;
        #20;

        // Test reset
        reset = 1;
        #10;

        reset = 0;
        #10;

        // Additional tests
        d = 1;
        #20;

        d = 0;
        #20;

        $display("Test completed at time %0t", $time);
        $finish;
    end

endmodule