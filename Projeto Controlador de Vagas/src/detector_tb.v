module detector_tb();
    reg [3:0]E;
    wire S;

    initial begin
       $dumpfile("sim/detector_tb.vcd");
       $dumpvars(0, detector_tb);
    end

    detector detector1 (
        .E(E),
        .S(S)
    );

    initial begin
    E = 4'd0; #10
    E = 4'd1; #10
    E = 4'd2; #10
    E = 4'd3; #10
    E = 4'd4; #10
    E = 4'd5; #10
    E = 4'd6; #10
    E = 4'd7; #10
    E = 4'd8; #10
    E = 4'd9; #10
    E = 4'd10; #10
    E = 4'd11; #10
    E = 4'd12; #10
    E = 4'd13; #10
    E = 4'd14; #10
    E = 4'd15; #10
    $finish;

    end

    //tempo #10


endmodule