module topo (
    input  [8:0] sw,    // chavinhas da placa
    output [6:0] hex2,  // Q
    output [6:0] hex1,  // V
    output [6:0] hex0,   //B
    output [7:0] led
);
    assign led = sw[8:0];
    //
    wire [3:0] wire_Q; // vagas livres
    wire [1:0] wire_V; // vaga selecionada
    wire       wire_B; // lado

    // motorista
    motorista2 inteligencia_estacionamento (
        .P (sw[8]),      // preferencia
        .VE(sw[7:4]),    // lado das vagas da esquerda 
        .VD(sw[3:0]),    // lado da direita
        .Q (wire_Q),      // saida de Q
        .V (wire_V),      //Saida de V
        .B (wire_B)       // Saída B 
    );
	
	//displays
    //  hex 0, mostra o bloco escolhido
    bcd_para_7seg decod_hex0 (
        .a(1'b0), .b(1'b0), .c(1'b0), .d(wire_B),
        .G(hex0[6]), .F(hex0[5]), .E(hex0[4]), .D(hex0[3]), .C(hex0[2]), .B(hex0[1]), .A(hex0[0])
    );

    // hex 1, mostra a vaga escolhida
    bcd_para_7seg decod_hex1 (
        .a(1'b0), .b(1'b0), .c(wire_V[1]), .d(wire_V[0]),
        .G(hex1[6]), .F(hex1[5]), .E(hex1[4]), .D(hex1[3]), .C(hex1[2]), .B(hex1[1]), .A(hex1[0])
    );

    // Hex 2, mostra a quantidade de vagas
    bcd_para_7seg decod_hex2 (
        .a(wire_Q[3]), .b(wire_Q[2]), .c(wire_Q[1]), .d(wire_Q[0]),
        .G(hex2[6]), .F(hex2[5]), .E(hex2[4]), .D(hex2[3]), .C(hex2[2]), .B(hex2[1]), .A(hex2[0])
    );

endmodule
