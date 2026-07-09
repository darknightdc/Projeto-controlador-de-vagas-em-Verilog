module motorista2 (
    input P ,         // preferencia 0 ou 1 
    input [3:0] VE  ,  // vagas da esquerda 
    input [3:0] VD  ,  // vagas da direita
    output [3:0] Q ,   // somador quantidade de vagas livres
    output [1:0] V ,   // vaga preferidsa
    output B          //saida do bloco
    
);

// fios
    
    wire [2:0] q_ve;   
    wire [2:0] q_vd;  
    wire [1:0] v_vd; 
    wire [1:0] v_ve;   
    wire d_ve;        
    wire d_vd;        

    codificador direito  (.E(VD), .S(q_vd));
    codificador esquerdo (.E(VE), .S(q_ve));

     vaga direita  (.E(VD), .S(v_vd));
    vaga esquerda (.E(VE), .S(v_ve));

    detector direitaD  (.E(VD), .S(d_vd));
    detector esquerdoD (.E(VE), .S(d_ve));

    seletor bloco (
        .E(d_ve),
        .D(d_vd),
        .P(P),
        .S(B)
    );




// Somador de 3 bits
somador_3b somador3b_1 (
  
        .a(q_ve),     // Entrada A de 3 bits
        .b(q_vd),     // Entrada B de 3 bits
        .ci(1'b0),    // Carry = 0
        .s(Q[2:0]),   // bit da soma vao para os menores
        .co(Q[3])     // carry in vai pro bit mais significativo
    );


mux22a mux22a_1 (

        .dado_a(v_ve),    // se o barramento de b for 0
        .dado_b(v_vd),    // se o barramento for 1
        .s(B),     //saida do seletor de lado
        .y(V)      //saida no pino princial


);
endmodule