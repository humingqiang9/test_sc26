// Testbench for D Flip-Flop
module dff_testbench;
  
  // Inputs
  reg D;
  reg CLK;
  reg RST;
  
  // Outputs
  wire Q;
  wire Q_N;
  
  // Instantiate the D Flip-Flop module
  dff uut (
    .D(D),
    .CLK(CLK),
    .RST(RST),
    .Q(Q),
    .Q_N(Q_N)
  );
  
  // Clock generation
  initial begin
    CLK = 0;
    forever #5 CLK = ~CLK;  // Toggle clock every 5 time units
  end
  
  // Test sequence
  initial begin
    // Initialize signals
    D = 0;
    RST = 1;
    
    // Wait for a bit
    #10;
    
    // Release reset
    RST = 0;
    #10;
    
    // Test different input values
    D = 1;
    #20;
    
    D = 0;
    #20;
    
    D = 1;
    #20;
    
    D = 0;
    #20;
    
    // Test reset functionality
    RST = 1;
    #10;
    
    RST = 0;
    #20;
    
    // Finish simulation
    $finish;
  end
  
  // Monitor signals
  initial begin
    $monitor("Time: %0t | D: %b | CLK: %b | RST: %b | Q: %b | Q_N: %b", 
             $time, D, CLK, RST, Q, Q_N);
  end
  
endmodule

// Example D Flip-Flop module implementation for testing
module dff(D, CLK, RST, Q, Q_N);
  input D, CLK, RST;
  output reg Q;
  output wire Q_N;
  
  assign Q_N = ~Q;
  
  always @(posedge CLK or posedge RST) begin
    if (RST)
      Q <= 0;
    else
      Q <= D;
  end
endmodule