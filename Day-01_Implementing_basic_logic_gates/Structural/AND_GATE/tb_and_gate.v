module tb_and_gate;
reg a,b;
wire y;

and_gate uut(
.a(a),
.b(b),
.y(y)
);

initial begin
    $dumpfile("and.vcd");
    $dumpvars(0 , tb_and_gate);

    $display("A | B | Y | TIME");
    $monitor("%b %b %b %t", a,b,y,$time);

    //combination
    a=1'b0; b=1'b0; #10;
    a=1'b0; b=1'b1; #10;
    a=1'b1; b=1'b0; #10;
    a=1'b1; b=1'b1; #10;
    $finish;
end
endmodule