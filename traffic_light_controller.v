// Traffic Light Controller using Finite State Machine
// Controls traffic lights for main road and side road
// Main road: Red, Green, Yellow
// Side road: Red, Green, Yellow

module traffic_light_controller (
    input clk,           // System clock
    input reset,         // System reset
    output reg [2:0] main_light,   // Main road light: [2]Red [1]Yellow [0]Green
    output reg [2:0] side_light    // Side road light: [2]Red [1]Yellow [0]Green
);

    // Define states
    parameter IDLE = 3'b000,
              MAIN_GREEN = 3'b001,
              MAIN_YELLOW = 3'b010,
              SIDE_GREEN = 3'b011,
              SIDE_YELLOW = 3'b100;

    reg [2:0] current_state, next_state;

    // State register
    always @(posedge clk or posedge reset) begin
        if (reset)
            current_state <= IDLE;
        else
            current_state <= next_state;
    end

    // Next state logic
    always @(*) begin
        case (current_state)
            IDLE: next_state = MAIN_GREEN;
            
            MAIN_GREEN: begin
                if (timer_expired)  // In a real implementation, this would be connected to a timer
                    next_state = MAIN_YELLOW;
                else
                    next_state = MAIN_GREEN;
            end
            
            MAIN_YELLOW: begin
                if (timer_expired)  // In a real implementation, this would be connected to a timer
                    next_state = SIDE_GREEN;
                else
                    next_state = MAIN_YELLOW;
            end
            
            SIDE_GREEN: begin
                if (timer_expired)  // In a real implementation, this would be connected to a timer
                    next_state = SIDE_YELLOW;
                else
                    next_state = SIDE_GREEN;
            end
            
            SIDE_YELLOW: begin
                if (timer_expired)  // In a real implementation, this would be connected to a timer
                    next_state = MAIN_GREEN;
                else
                    next_state = SIDE_YELLOW;
            end
            
            default: next_state = IDLE;
        endcase
    end

    // Light control based on current state
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            main_light <= 3'b100;  // Red
            side_light <= 3'b001;  // Green (opposite of main initially)
        end
        else begin
            case (current_state)
                IDLE: begin
                    main_light <= 3'b100;  // Red
                    side_light <= 3'b100;  // Red
                end
                
                MAIN_GREEN: begin
                    main_light <= 3'b001;  // Green
                    side_light <= 3'b100;  // Red
                end
                
                MAIN_YELLOW: begin
                    main_light <= 3'b010;  // Yellow
                    side_light <= 3'b100;  // Red
                end
                
                SIDE_GREEN: begin
                    main_light <= 3'b100;  // Red
                    side_light <= 3'b001;  // Green
                end
                
                SIDE_YELLOW: begin
                    main_light <= 3'b100;  // Red
                    side_light <= 3'b010;  // Yellow
                end
                
                default: begin
                    main_light <= 3'b100;  // Red
                    side_light <= 3'b100;  // Red
                end
            endcase
        end
    end

    // Timer module for state transitions (simplified version)
    // In a real implementation, you would have a counter that generates the timer_expired signal
    reg [23:0] counter;  // 24-bit counter for longer timing
    reg timer_expired;
    
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            counter <= 0;
            timer_expired <= 0;
        end
        else begin
            if (counter >= 24'd24999999) begin  // Example: 25 million cycles for 500ms with 50MHz clock
                counter <= 0;
                timer_expired <= 1;
            end
            else begin
                counter <= counter + 1;
                timer_expired <= 0;
            end
        end
    end

endmodule

// Testbench for the traffic light controller
module tb_traffic_light_controller;
    reg clk;
    reg reset;
    wire [2:0] main_light;
    wire [2:0] side_light;
    
    // Instantiate the traffic light controller
    traffic_light_controller uut (
        .clk(clk),
        .reset(reset),
        .main_light(main_light),
        .side_light(side_light)
    );
    
    // Clock generation
    initial begin
        clk = 0;
        forever #10 clk = ~clk;  // 20ns period (50MHz clock)
    end
    
    // Test sequence
    initial begin
        // Initialize
        reset = 1;
        #50;
        reset = 0;
        
        // Run simulation for several cycles
        #1000;
        
        $finish;
    end
    
    // Monitor outputs
    initial begin
        $monitor("Time: %0t | Main Light: %b | Side Light: %b | State: %s", 
                 $time, main_light, side_light, 
                 uut.current_state == 3'b000 ? "IDLE" :
                 uut.current_state == 3'b001 ? "MAIN_GREEN" :
                 uut.current_state == 3'b010 ? "MAIN_YELLOW" :
                 uut.current_state == 3'b011 ? "SIDE_GREEN" :
                 uut.current_state == 3'b100 ? "SIDE_YELLOW" : "UNKNOWN");
    end

endmodule