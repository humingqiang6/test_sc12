// Bancada de testes para o D Flip-Flop
`timescale 1ns/1ps

module testbench;

    // Declaração de sinais
    reg clk;
    reg reset;
    reg d;
    wire q;

    // Instanciação do módulo D Flip-Flop
    d_flipflop uut (
        .clk(clk),
        .reset(reset),
        .d(d),
        .q(q)
    );

    // Geração do clock
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // Clock de 10ns de período (5ns alto, 5ns baixo)
    end

    // Estimulos de teste
    initial begin
        // Inicialização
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
        
        // Teste com entrada d = 1 novamente
        d = 1;
        #20;
        
        // Teste com reset ativo
        reset = 1;
        #10;
        
        // Liberação do reset com d = 1 (deve ir para 0 após reset liberado)
        reset = 0;
        #20;
        
        // Finalização
        $finish;
    end

    // Monitoramento dos sinais
    initial begin
        $monitor("Tempo: %0t | Reset: %b | D: %b | Q: %b", $time, reset, d, q);
    end

endmodule
