module vaga_tb;


    reg [3:0] E;

 
    wire [1:0] S;


    vaga UUT (
        .E(E),
        .S(S)
    );

    initial begin
        // Gtkwave
        $dumpfile("sim/vaga_tb.vcd"); 
        $dumpvars(0, vaga_tb);

        //tabela verdade do exemplo 

        E = 4'b0000; #10; 
        E = 4'b0001; #10;
        E = 4'b0010; #10; 
        E = 4'b0011; #10; 
        E = 4'b0100; #10; 
        E = 4'b0101; #10; 
        E = 4'b0110; #10; 
        E = 4'b0111; #10; 
        
        E = 4'b1000; #10; 
        E = 4'b1001; #10; 
        E = 4'b1010; #10; 
        E = 4'b1011; #10; 
        
        E = 4'b1100; #10; 
        E = 4'b1101; #10; 
        E = 4'b1110; #10; 
        E = 4'b1111; #10; 

    
        $finish;
    end

endmodule