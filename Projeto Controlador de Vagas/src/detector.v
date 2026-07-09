module detector(
    input wire [3:0] E,
    output wire S
);

nand nand1 (S, E[3], E[2], E[1], E[0]);

endmodule