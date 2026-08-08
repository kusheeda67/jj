`timescale 1ns/1ps

module sr_flip_flop_tb;

reg S;
reg R;
reg clk;

wire Q;
wire Qbar;


sr_flip_flop uut(
    .S(S),
    .R(R),
    .clk(clk),
    .Q(Q),
    .Qbar(Qbar)
);


always #5 clk = ~clk;


initial begin

    $monitor("Time=%0t S=%b R=%b Q=%b Qbar=%b",
              $time,S,R,Q,Qbar);


    clk = 0;

    // Hold state
    S = 0;
    R = 0;
    #10;

    // Set condition
    S = 1;
    R = 0;
    #10;


    // Reset condition
    S = 0;
    R = 1;
    #10;


    // Invalid condition
    S = 1;
    R = 1;
    #10;


    $finish;

end

endmodule