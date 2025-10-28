// Testbench for D Flip-Flop
`timescale 1ns/1ps

module testbench_dff;

    // Inputs
    reg clk;
    reg reset;
    reg d;
    
    // Outputs
    wire q;
    wire q_bar;

    // Instantiate the D Flip-Flop module
    d_flipflop uut (
        .clk(clk),
        .reset(reset),
        .d(d),
        .q(q),
        .q_bar(q_bar)
    );

    // Clock generation - 10ns period
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // Toggle every 5ns to get 10ns period
    end

    // Test sequence
    initial begin
        // Initialize
        $display("Starting D Flip-Flop test");
        $monitor("Time: %0t ns, D: %b, CLK: %b, Q: %b, Q_BAR: %b, RESET: %b", 
                 $time, d, clk, q, q_bar, reset);
        
        // Initial conditions
        reset = 1;
        d = 0;
        #10;  // Wait for reset
        
        // Release reset
        reset = 0;
        #10;
        
        // Test data input changes
        d = 1;
        #20;
        
        d = 0;
        #20;
        
        d = 1;
        #20;
        
        // Test reset functionality
        reset = 1;
        #10;
        
        reset = 0;
        d = 0;
        #20;
        
        d = 1;
        #20;
        
        // End simulation
        #20;
        $display("Test completed");
        $finish;
    end

endmodule