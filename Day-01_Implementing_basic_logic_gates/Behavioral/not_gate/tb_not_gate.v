`timescale 1ns/1ps
module tb_not_gate;
reg a;
wire y;

not_gate uut(.a(a), .y(y));
initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0, tb_not_gate);

    $display("A | Y | TIME");
    $monitor("%b %b %t", a,y,$time);

    a=0;#1;
    a=1;#1;
    $finish;
end
endmodule