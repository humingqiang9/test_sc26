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

    // Geração do clock
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // Clock com período de 10ns
    end

    // Procedimento de teste
    initial begin
        // Inicialização
        $display("Iniciando teste do flip-flop D");
        $monitor("Tempo: %0t, clk: %b, reset: %b, d: %b, q: %b", $time, clk, reset, d, q);
        
        // Reset inicial
        reset = 1;
        d = 0;
        #10;
        
        // Liberação do reset
        reset = 0;
        #10;
        
        // Teste com entrada d = 1
        d = 1;
        #20;
        
        // Teste com entrada d = 0
        d = 0;
        #20;
        
        // Alternando entradas
        d = 1;
        #10;
        d = 0;
        #10;
        d = 1;
        #10;
        
        // Teste de reset durante operação
        reset = 1;
        #10;
        reset = 0;
        #20;
        
        $display("Teste finalizado");
        $finish;
    end

endmodule