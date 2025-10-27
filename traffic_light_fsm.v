// Traffic Light Controller using Finite State Machine
module traffic_light_fsm (
    input wire clk,
    input wire reset,
    output reg [2:0] traffic_light // [2] Red, [1] Yellow, [0] Green
);

    // Define states
    parameter RED_STATE    = 3'b000;
    parameter GREEN_STATE  = 3'b001;
    parameter YELLOW_STATE = 3'b010;

    // Internal state register
    reg [2:0] current_state, next_state;

    // Timing parameters (in clock cycles)
    parameter RED_TIME    = 25'd20000000; // 1 second at 25MHz
    parameter GREEN_TIME  = 25'd15000000; // 0.6 seconds at 25MHz  
    parameter YELLOW_TIME = 25'd5000000;  // 0.2 seconds at 25MHz

    // Counter for timing
    reg [24:0] counter;

    // State register
    always @(posedge clk or posedge reset) begin
        if (reset)
            current_state <= RED_STATE;
        else
            current_state <= next_state;
    end

    // Counter for timing
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            counter <= 25'd0;
        end
        else if (current_state == next_state) begin  // Stay in same state
            if (counter < get_max_count(current_state))
                counter <= counter + 1'b1;
            else
                counter <= 25'd0;  // Reset counter when max reached
        end
        else begin  // State changed, reset counter
            counter <= 25'd0;
        end
    end

    // Determine max count based on current state
    function [24:0] get_max_count;
        input [2:0] state;
        begin
            case (state)
                RED_STATE:    get_max_count = RED_TIME;
                GREEN_STATE:  get_max_count = GREEN_TIME;
                YELLOW_STATE: get_max_count = YELLOW_TIME;
                default:      get_max_count = RED_TIME;
            endcase
        end
    endfunction

    // Next state logic
    always @(*) begin
        case (current_state)
            RED_STATE: begin
                if (counter >= RED_TIME - 1)
                    next_state = GREEN_STATE;
                else
                    next_state = RED_STATE;
            end
            GREEN_STATE: begin
                if (counter >= GREEN_TIME - 1)
                    next_state = YELLOW_STATE;
                else
                    next_state = GREEN_STATE;
            end
            YELLOW_STATE: begin
                if (counter >= YELLOW_TIME - 1)
                    next_state = RED_STATE;
                else
                    next_state = YELLOW_STATE;
            end
            default: next_state = RED_STATE;
        endcase
    end

    // Output logic - set traffic light based on current state
    always @(*) begin
        case (current_state)
            RED_STATE:    traffic_light = 3'b100;     // Red only
            GREEN_STATE:  traffic_light = 3'b001;     // Green only
            YELLOW_STATE: traffic_light = 3'b010;     // Yellow only
            default:      traffic_light = 3'b100;     // Default to Red
        endcase
    end

endmodule

// Testbench for the traffic light controller
module tb_traffic_light_fsm;
    reg clk;
    reg reset;
    wire [2:0] traffic_light;

    traffic_light_fsm uut (
        .clk(clk),
        .reset(reset),
        .traffic_light(traffic_light)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #10 clk = ~clk;  // 50MHz clock (10ns period)
    end

    // Stimulus
    initial begin
        $display("Time, State, Light(RYG)");
        $monitor("%0t, %b, %b", $time, uut.current_state, traffic_light);
        
        reset = 1;
        #50;
        reset = 0;
        
        #50000000;  // Run simulation for a while
        $finish;
    end

endmodule