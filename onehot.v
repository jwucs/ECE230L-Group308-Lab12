module onehot(
    input W,
    input Clk,
    input Reset,
    output Z,
    output [4:0] States
);

wire Astate, Bstate, Cstate, Dstate, Estate;
wire Bnode, Cnode, Dnode, Enode;

dff Adff(
    .Default(1'b1),
    .D(1'b0),
    .clk(Clk),
    .reset(Reset),
    .Q(Astate)
);

dff Bdff(
    .Default(1'b0),
    .D(Bnode),
    .clk(Clk),
    .reset(Reset),
    .Q(Bstate)
);

dff Cdff(
    .Default(1'b0),
    .D(Cnode),
    .clk(Clk),
    .reset(Reset),
    .Q(Cstate)
);

dff Ddff(
    .Default(1'b0),
    .D(Dnode),
    .clk(Clk),
    .reset(Reset),
    .Q(Dstate)
);

dff Edff(
    .Default(1'b0),
    .D(Enode),
    .clk(Clk),
    .reset(Reset),
    .Q(Estate)
);

assign Z = Cstate | Estate;

assign Bnode = ~W & (Astate | Dstate | Estate);
assign Cnode = ~W & (Bstate | Cstate);
assign Dnode = W & (Astate | Bstate | Cstate);
assign Enode = W & (Dstate | Estate);

assign States = {Estate, Dstate, Cstate, Bstate, Astate};

endmodule