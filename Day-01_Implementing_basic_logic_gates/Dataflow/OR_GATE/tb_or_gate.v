module tb_or_gate;
reg a,b;
wire y;

or_gate uut(
.a(a),
.b(b),
.y(y)
);

initial begin
    $dumpfile("or.vcd");
    $dumpvars(0, tb_or_gate);

    //$display("A | B | Y | TIME");
    $monitor("a=%b| b=%b| y=%b| time=%0t", a,b,y,$time);

    a=1'b0; b=1'b0; #1;
    a=1'b0; b=1'b1; #1;
    a=1'b1; b=1'b0; #1;
    a=1'b1; b=1'b1; #1;
    $finish;
end
endmodule