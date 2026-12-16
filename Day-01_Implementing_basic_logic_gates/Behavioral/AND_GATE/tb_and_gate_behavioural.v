module tb_and_gate_behavioural;
reg a,b;
wire y;

and_gate_behavioural uut(
    .a(a),
    .b(b),
    .y(y)
);

initial begin  
    //for waveform
    $dumpfile("dump.vcd");
    $dumpvars(0,tb_and_gate_behavioural);

    //simulation files
    $display(" A | B | Y | TIME");
    $monitor("%b %b %b %t", a,b,y,$time);
    a=0;b=0;#1;  // 1 sec 
    a=0;b=1;#1;
    a=1;b=0;#1;
    a=1;b=1;#1;
    $finish;
end
endmodule