`timescale 1ps/1ps
module tb_xor_gate;
reg a,b;
wire y;

xor_gate uut(
.a(a),
.b(b),
.y(y)
);

initial begin
    $dumpfile("xor.vcd");
    $dumpvars(0,tb_xor_gate);

    $monitor("A=%b|B=%b|Y=%b|Time=%0t", a,b,y,$time);
    a=1'b0; b=1'b0; #10;
    a=1'b0; b=1'b1; #10;
    a=1'b1; b=1'b0; #10;
    a=1'b1; b=1'b1; #10;
    $finish;
end
endmodule