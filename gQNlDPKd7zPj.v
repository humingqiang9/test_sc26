// 交通灯状态机控制器
// 模块定义
module traffic_light_fsm (
    input wire clk,        // 时钟信号
    input wire rst_n,      // 复位信号，低电平有效
    output reg [2:0] lights // 交通灯输出: [2]红灯, [1]黄灯, [0]绿灯
);

    // 定义状态
    parameter RED    = 3'b001;
    parameter YELLOW = 3'b010;
    parameter GREEN  = 3'b100;
    
    // 定义状态寄存器
    reg [2:0] current_state, next_state;
    
    // 计数器用于延时
    reg [23:0] counter;  // 假设时钟为50MHz，用于产生秒级延时
    parameter T_RED    = 25000000;  // 红灯持续时间 (约0.5秒用于演示，实际可调整)
    parameter T_YELLOW = 5000000;   // 黄灯持续时间 (约0.1秒用于演示，实际可调整) 
    parameter T_GREEN  = 20000000;  // 绿灯持续时间 (约0.4秒用于演示，实际可调整)
    
    // 状态转换 (同步复位)
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            current_state <= RED;
            counter <= 0;
        end else begin
            if (counter == 0) begin
                current_state <= next_state;
                case (next_state)
                    RED:    counter <= T_RED;
                    YELLOW: counter <= T_YELLOW;
                    GREEN:  counter <= T_GREEN;
                    default: counter <= T_RED;
                endcase
            end else begin
                counter <= counter - 1;
            end
        end
    end
    
    // 确定下一个状态
    always @(*) begin
        case (current_state)
            RED:    next_state = GREEN;
            YELLOW: next_state = RED;
            GREEN:  next_state = YELLOW;
            default: next_state = RED;
        endcase
    end
    
    // 输出逻辑 - 控制交通灯
    always @(*) begin
        case (current_state)
            RED:    lights = 3'b100;  // 红灯亮
            YELLOW: lights = 3'b010;  // 黄灯亮
            GREEN:  lights = 3'b001;  // 绿灯亮
            default: lights = 3'b100;  // 默认红灯亮
        endcase
    end
    
endmodule

// 测试模块
module tb_traffic_light_fsm;
    reg clk;
    reg rst_n;
    wire [2:0] lights;
    
    // 实例化被测模块
    traffic_light_fsm uut (
        .clk(clk),
        .rst_n(rst_n),
        .lights(lights)
    );
    
    // 生成时钟
    initial begin
        clk = 0;
        forever #10 clk = ~clk;  // 50MHz时钟周期
    end
    
    // 初始化和测试
    initial begin
        rst_n = 0;
        #100;
        rst_n = 1;  // 释放复位
        
        // 运行一段时间观察状态变化
        #1000000;  // 运行足够长时间
        $finish;
    end
    
    // 监控输出
    initial begin
        $monitor("Time: %0t | Lights: %b (R:%b Y:%b G:%b)", 
                 $time, lights, lights[2], lights[1], lights[0]);
    end
    
endmodule