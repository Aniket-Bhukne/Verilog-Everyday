module tb_not_gate;
reg a;
wire y;

not_gate uut(
    .a(a),
    .y(y)
);

initial begin
    //waveform
    $dumpfile("waveform.vcd");
    $dumpvars(0, tb_not_gate);

    //simulation
    $display("A | B | Y | TIME");
    $monitor("%b %b %t", a,y,$time);
    
    //combinations
    a=1'b0; #10;
    a=1'b1; #10;
    $finish;
end
endmodule