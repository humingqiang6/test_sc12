// Testbench for D Flip-Flop
`timescale 1ns/1ps

module test_d_flipflop();

    // Test signals
    reg clk;
    reg reset;
    reg d;
    wire q;
    wire q_bar;

    // Instantiate the D flip-flop
    d_flipflop uut (
        .clk(clk),
        .reset(reset),
        .d(d),
        .q(q),
        .q_bar(q_bar)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10ns period
    end

    // Test stimulus
    initial begin
        // Initialize signals
        reset = 1;
        d = 0;
        
        // Reset the flip-flop
        #10;
        reset = 0;
        
        // Test various input combinations
        #15;
        d = 1;  // Set D to 1
        #10;
        d = 0;  // Set D to 0
        #10;
        d = 1;  // Set D to 1 again
        #10;
        reset = 1;  // Reset the flip-flop
        #10;
        reset = 0;  // Release reset
        #10;
        d = 1;  // Set D to 1
        #10;
        d = 0;  // Set D to 0
        #10;
        
        // End simulation
        $display("Simulation finished");
        $finish;
    end

    // Monitor signals
    initial begin
        $monitor("Time: %0t | Reset: %b | D: %b | Q: %b | Q_Bar: %b", 
                 $time, reset, d, q, q_bar);
    end

endmodule