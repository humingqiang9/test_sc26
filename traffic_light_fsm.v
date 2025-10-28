// Traffic Light Controller using Finite State Machine
// This module controls a simple traffic light system with 4 states:
// 1. Green for main road (30 seconds)
// 2. Yellow for main road (5 seconds) 
// 3. Red for main road, Green for side road (25 seconds)
// 4. Red for main road, Yellow for side road (5 seconds)

module traffic_light_fsm (
    input clk,        // System clock (1Hz - for simulation, scale as needed)
    input reset,      // Reset signal
    output reg [2:0] main_road,   // Main road light: [2]Red, [1]Yellow, [0]Green
    output reg [2:0] side_road    // Side road light: [2]Red, [1]Yellow, [0]Green
);

    // Define states
    parameter IDLE = 3'b000,
              MAIN_GREEN = 3'b001,
              MAIN_YELLOW = 3'b010,
              SIDE_GREEN = 3'b011,
              SIDE_YELLOW = 3'b100;

    // Internal signals
    reg [2:0] current_state, next_state;
    reg [31:0] counter;  // Counter for timing
    parameter COUNT_MAX_MAIN_GREEN = 30;    // 30 seconds for main green
    parameter COUNT_MAX_MAIN_YELLOW = 5;    // 5 seconds for main yellow
    parameter COUNT_MAX_SIDE_GREEN = 25;    // 25 seconds for side green
    parameter COUNT_MAX_SIDE_YELLOW = 5;    // 5 seconds for side yellow

    // State register
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= IDLE;
            counter <= 0;
        end else begin
            if (counter < get_max_count(current_state)) begin
                counter <= counter + 1;
            end else begin
                counter <= 0;
                current_state <= next_state;
            end
        end
    end

    // Next state logic
    always @(*) begin
        case (current_state)
            IDLE: next_state = MAIN_GREEN;
            MAIN_GREEN: next_state = MAIN_YELLOW;
            MAIN_YELLOW: next_state = SIDE_GREEN;
            SIDE_GREEN: next_state = SIDE_YELLOW;
            SIDE_YELLOW: next_state = MAIN_GREEN;
            default: next_state = IDLE;
        endcase
    end

    // Output logic
    always @(*) begin
        case (current_state)
            IDLE: begin
                main_road = 3'b100;  // Red
                side_road = 3'b100;  // Red
            end
            MAIN_GREEN: begin
                main_road = 3'b001;  // Green
                side_road = 3'b100;  // Red
            end
            MAIN_YELLOW: begin
                main_road = 3'b010;  // Yellow
                side_road = 3'b100;  // Red
            end
            SIDE_GREEN: begin
                main_road = 3'b100;  // Red
                side_road = 3'b001;  // Green
            end
            SIDE_YELLOW: begin
                main_road = 3'b100;  // Red
                side_road = 3'b010;  // Yellow
            end
            default: begin
                main_road = 3'b100;  // Red
                side_road = 3'b100;  // Red
            end
        endcase
    end

    // Function to get max count for each state
    function [31:0] get_max_count;
        input [2:0] state;
        begin
            case (state)
                MAIN_GREEN: get_max_count = COUNT_MAX_MAIN_GREEN;
                MAIN_YELLOW: get_max_count = COUNT_MAX_MAIN_YELLOW;
                SIDE_GREEN: get_max_count = COUNT_MAX_SIDE_GREEN;
                SIDE_YELLOW: get_max_count = COUNT_MAX_SIDE_YELLOW;
                default: get_max_count = 0;
            endcase
        end
    endfunction

endmodule

// Testbench for the traffic light controller
module traffic_light_tb;
    reg clk, reset;
    wire [2:0] main_road, side_road;
    
    traffic_light_fsm uut (
        .clk(clk),
        .reset(reset),
        .main_road(main_road),
        .side_road(side_road)
    );
    
    initial begin
        clk = 0;
        reset = 1;
        #10;
        reset = 0;
    end
    
    always #5 clk = ~clk;  // 10 time units period -> 0.1Hz (for simulation)
    
    // End simulation after some time
    initial begin
        #500;  // Run for 500 time units
        $finish;
    end
    
    // Monitor outputs
    initial begin
        $monitor("Time: %0t | Main: R=%b Y=%b G=%b | Side: R=%b Y=%b G=%b | State: %b", 
                 $time, main_road[2], main_road[1], main_road[0], 
                 side_road[2], side_road[1], side_road[0], uut.current_state);
    end
endmodule