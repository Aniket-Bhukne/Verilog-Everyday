`timescale 1ps/1ps
module tb_or_gate;
reg a,b;
wire y;
or_gate uut(
    .a(a),
    .b(b),
    .y(y)
);
initial begin
    //waveform
    $dumpfile("dump.vcd");
    $dumpvars(0,tb_or_gate);

    //simulation
    $display("A | B | Y | TIME");
    $monitor("%b %b %b %t",a,b,y,$time);

    //combinations
    a=0;b=0;#1;
    a=0;b=1;#1;
    a=1;b=0;#1;
    a=1;b=1;#1;
    $finish;

end
endmodule