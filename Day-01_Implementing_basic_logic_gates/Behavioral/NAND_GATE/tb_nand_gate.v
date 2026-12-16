`timescale 1ps/1ps
module tb_nand_gate;
reg a,b;
wire y;

nand_gate uut(
    .a(a),
    .b(b),
    .y(y)
);

initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0, tb_nand_gate);

    $display("A | B | Y | TIME");
    $monitor("%b %b %b %t", a,b,y,$time);

    //combination 
    // so i learned that writing a=0 is unsized number, which is not problem for simple testbench
    //but writing a=1'b0 is sized, which shows exact bit width of a 
    //a=1 means 1 bit long
    //'b = binary 
    //0 value is LOW
    a=1'b0; b=1'b0;#10;
    a=1'b0; b=1'b1;#10;
    a=1'b1; b=1'b0;#10;
    a=1'b1; b=1'b1;#10;
    $finish;
end
endmodule