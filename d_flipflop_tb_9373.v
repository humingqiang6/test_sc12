// Testbench for D Flip-Flop
module d_flipflop_tb;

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

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10 time unit clock period
    end

    // Test stimulus
    initial begin
        // Initialize signals
        reset = 1;
        d = 0;
        
        // Apply reset
        #10;
        $display("Time: %0t - Reset active, Q = %b, Q_bar = %b", $time, q, q_bar);
        
        // Release reset
        reset = 0;
        #10;
        $display("Time: %0t - After reset release, Q = %b, Q_bar = %b", $time, q, q_bar);
        
        // Test data input
        d = 1;
        #10;
        $display("Time: %0t - D=1, Q = %b, Q_bar = %b", $time, q, q_bar);
        
        d = 0;
        #10;
        $display("Time: %0t - D=0, Q = %b, Q_bar = %b", $time, q, q_bar);
        
        d = 1;
        #10;
        $display("Time: %0t - D=1, Q = %b, Q_bar = %b", $time, q, q_bar);
        
        d = 0;
        #10;
        $display("Time: %0t - D=0, Q = %b, Q_bar = %b", $time, q, q_bar);
        
        // Test reset again
        reset = 1;
        #10;
        $display("Time: %0t - Reset active again, Q = %b, Q_bar = %b", $time, q, q_bar);
        
        // Release reset with D=1 (should still reset to 0)
        reset = 0;
        d = 1;
        #10;
        $display("Time: %0t - After reset release with D=1, Q = %b, Q_bar = %b", $time, q, q_bar);
        
        // Finish simulation
        #20;
        $finish;
    end

endmodule