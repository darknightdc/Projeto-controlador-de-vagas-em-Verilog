module seletor_tb;

    // Entrada
    reg E;
    reg D;
    reg P;

    // Saída 
    wire S;

    seletor UUT (
        .E(E),
        .D(D),
        .P(P),
        .S(S)
    );

  
    initial begin
        // gtkwave
        $dumpfile("sim/seletor_tb.vcd"); 
        $dumpvars(0, seletor_tb);

        //tabela seletor slide aula 12
        E = 0; D = 0; P = 0; #10; 
        E = 0; D = 0; P = 1; #10; 
        E = 0; D = 1; P = 0; #10; 
        E = 0; D = 1; P = 1; #10; 
        
        E = 1; D = 0; P = 0; #10; 
        E = 1; D = 0; P = 1; #10; 
        E = 1; D = 1; P = 0; #10; 
        E = 1; D = 1; P = 1; #10; 

        
        $finish;
    end

endmodule