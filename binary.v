module binary(
    input W, Clk, Reset,
    output Z,
    output [2:0] States
);

wire [2:0] Nodes;

dff qzero(
.Default(1'b0),
.D(Nodes[0]),
.clk(Clk),
.reset(Reset),
.Q(States[0])
);

dff qone(
.Default(1'b0),
.D(Nodes[1]),
.clk(Clk),
.reset(Reset),
.Q(States[1])
);

dff qtwo(
.Default(1'b0),
.D(Nodes[2]),
.clk(Clk),
.reset(Reset),
.Q(States[2])
);

assign Z = States[2] | (States[1] & ~States[0]);

assign Nodes[0] = (~W & ~States[1] & ~States[0]) | (~W & States[1] & States[0]) | (W & ~States[2] & ~States[1]) | (W & ~States[2] & ~States[0]);
assign Nodes[1] = (States[1] & ~States[0]) | (~States[1] & States[0]) | (W & ~States[2] & ~States[1]);
assign Nodes[2] = (W & States[2]) | (W & States[1] & States[0]);

endmodule