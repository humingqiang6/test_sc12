// Testbench for D Flip-Flop
module test_d_flipflop;
  
  // Declare signals
  reg clk;
  reg reset;
  reg d;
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
  
  // Generate clock signal
  initial begin
    clk = 0;
    forever #5 clk = ~clk;  // Toggle clk every 5 time units
  end
  
  // Apply test vectors
  initial begin
    // Initialize signals
    reset = 1;
    d = 0;
    
    // Reset the flip-flop
    #10;
    reset = 0;
    
    // Test different input combinations
    #10;
    d = 1;
    #10;
    d = 0;
    #10;
    d = 1;
    #10;
    d = 0;
    
    // End simulation
    #10;
    $finish;
  end
  
  // Monitor outputs
  initial begin
    $monitor("Time: %0t | Reset: %b | D: %b | Q: %b | Q_Bar: %b", 
             $time, reset, d, q, q_bar);
  end

endmodule