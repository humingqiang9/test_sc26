// Traffic Light Controller using Finite State Machine
// Designed for a simple traffic light system with pedestrian crossing

module traffic_light_fsm (
    input wire clk,
    input wire reset,
    input wire pedestrian_request,
    output reg [2:0] ns_light,  // North-South lights: [2]Red, [1]Yellow, [0]Green
    output reg [2:0] ew_light   // East-West lights: [2]Red, [1]Yellow, [0]Green
);

    // Define states for the traffic light FSM
    parameter IDLE = 3'b000;
    parameter NS_GREEN = 3'b001;
    parameter NS_YELLOW = 3'b010;
    parameter EW_GREEN = 3'b011;
    parameter EW_YELLOW = 3'b100;
    
    reg [2:0] current_state, next_state;
    reg [21:0] counter;  // Counter for timing (22 bits to count up to ~4M cycles)
    parameter NS_GREEN_TIME = 22'd2000000;   // 2M cycles = ~20 seconds at 100MHz
    parameter YELLOW_TIME = 22'd400000;      // 400k cycles = ~4 seconds at 100MHz
    parameter EW_GREEN_TIME = 22'd2000000;   // 2M cycles = ~20 seconds at 100MHz
    parameter ALL_RED_TIME = 22'd100000;     // 100k cycles = ~1 second at 100MHz
    
    // State register
    always @(posedge clk or posedge reset) begin
        if (reset)
            current_state <= IDLE;
        else
            current_state <= next_state;
    end
    
    // Counter for timing
    always @(posedge clk or posedge reset) begin
        if (reset)
            counter <= 22'b0;
        else if (current_state == next_state)  // Stay at current count if state is changing
            counter <= counter + 1'b1;
        else
            counter <= 22'b0;  // Reset counter when changing state
    end
    
    // Next state logic
    always @(*) begin
        case (current_state)
            IDLE: 
                if (!reset)
                    next_state = NS_GREEN;
                else
                    next_state = IDLE;
                    
            NS_GREEN:
                if (counter >= NS_GREEN_TIME)
                    next_state = NS_YELLOW;
                else
                    next_state = NS_GREEN;
                    
            NS_YELLOW:
                if (counter >= YELLOW_TIME)
                    next_state = EW_GREEN;
                else
                    next_state = NS_YELLOW;
                    
            EW_GREEN:
                if (counter >= EW_GREEN_TIME)
                    next_state = EW_YELLOW;
                else
                    next_state = EW_GREEN;
                    
            EW_YELLOW:
                if (counter >= YELLOW_TIME)
                    next_state = NS_GREEN;  // Cycle back to NS_GREEN
                else
                    next_state = EW_YELLOW;
                    
            default:
                next_state = IDLE;
        endcase
    end
    
    // Output logic - determine light states based on current state
    always @(*) begin
        case (current_state)
            IDLE: begin
                ns_light = 3'b100;  // North-South: Red
                ew_light = 3'b100;  // East-West: Red
            end
            NS_GREEN: begin
                ns_light = 3'b001;  // North-South: Green
                ew_light = 3'b100;  // East-West: Red
            end
            NS_YELLOW: begin
                ns_light = 3'b010;  // North-South: Yellow
                ew_light = 3'b100;  // East-West: Red
            end
            EW_GREEN: begin
                ns_light = 3'b100;  // North-South: Red
                ew_light = 3'b001;  // East-West: Green
            end
            EW_YELLOW: begin
                ns_light = 3'b100;  // North-South: Red
                ew_light = 3'b010;  // East-West: Yellow
            end
            default: begin
                ns_light = 3'b100;  // Default: Red
                ew_light = 3'b100;  // Default: Red
            end
        endcase
    end
    
endmodule

// Testbench for the traffic light controller
module tb_traffic_light_fsm;
    reg clk;
    reg reset;
    reg pedestrian_request;
    wire [2:0] ns_light;
    wire [2:0] ew_light;
    
    // Instantiate the traffic light module
    traffic_light_fsm uut (
        .clk(clk),
        .reset(reset),
        .pedestrian_request(pedestrian_request),
        .ns_light(ns_light),
        .ew_light(ew_light)
    );
    
    // Generate clock
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10ns period = 100MHz
    end
    
    // Test sequence
    initial begin
        $display("Time, NS_Light, EW_Light");
        $monitor("%0t, NS:%b, EW:%b", $time, ns_light, ew_light);
        
        reset = 1;
        pedestrian_request = 0;
        #20;
        
        reset = 0;
        #100;  // Run through several state transitions
        
        $finish;
    end
    
endmodule