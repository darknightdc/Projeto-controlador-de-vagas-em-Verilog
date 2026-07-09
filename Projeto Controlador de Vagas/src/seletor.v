module seletor (
    input  E, // se tiver vaga na esquerda
    input  D, // se tiver vaga na direita
    input  P, //preferencia 0=e; 1=d
    output S  // 0e, 1d
);
    assign S = (~E & D) | (~E & P) | (D & P);

endmodule