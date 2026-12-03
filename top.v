module top(
    input sw, // w
    output [9:0] led, // see IO table
    input btnC, // clk
    input btnU // reset
);
    binary binar(
        .W(sw),
        .Clk(btnC),
        .Z(led[1]),
        .States(led[9:7]),
        .Reset(btnU)
    );
    
    onehot one(
        .W(sw),
        .Clk(btnC),
        .Z(led[0]),
        .States(led[6:2]),
        .Reset(btnU)
    );
    

endmodule