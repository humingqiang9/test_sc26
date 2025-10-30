// Bancada de testes para o flip-flop D
`timescale 1ns/1ps

module tb_d_flipflop;
    // Declaração de sinais
    reg clk;
    reg reset;
    reg d;
    wire q;
    
    // Instanciação do módulo a ser testado
    d_flipflop uut (
        .clk(clk),
        .reset(reset),
        .d(d),
        .q(q)
    );
    
    // Geração de clock
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // Clock com período de 10 unidades (5+5)
    end
    
    // Procedimento de teste
    initial begin
        // Inicialização
        $display("Iniciando teste do flip-flop D");
        $monitor("Tempo=%0t, clk=%b, reset=%b, d=%b, q=%b", $time, clk, reset, d, q);
        
        // Teste 1: Reset
        reset = 1;
        d = 1;
        #10;
        
        // Teste 2: Sair do reset com d=1
        reset = 0;
        #10;
        
        // Teste 3: Mudança de d para 0
        d = 0;
        #20;
        
        // Teste 4: Mudança de d para 1
        d = 1;
        #20;
        
        // Teste 5: Reset novamente
        reset = 1;
        #10;
        
        // Finalizar simulação
        #20;
        $display("Teste finalizado");
        $finish;
    end
endmodule