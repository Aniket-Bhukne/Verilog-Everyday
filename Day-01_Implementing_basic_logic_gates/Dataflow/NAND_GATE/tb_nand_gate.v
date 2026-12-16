module tb_nand_gate;
reg a,b;
wire y;

nand_gate uut(
.a(a),
.b(b),
.y(y)
);

initial begin
    $dumpfile("nand.vcd");
    $dumpvars(0, tb_nand_gate);

    $monitor("A=%b| b=%b| y=%b| time=%0t",a,b,y,$time);
    a=1'b0; b=1'b0; #10;
    a=1'b0; b=1'b1; #10;
    a=1'b1; b=1'b0; #10;
    a=1'b1; b=1'b1; #10;
    $finish;
end
endmodule