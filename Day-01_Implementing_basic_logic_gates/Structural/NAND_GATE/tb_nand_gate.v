module tb_nand_gate;
reg a,b;
wire y;

nand_gate uut(
    .a(a),
    .b(b),
    .y(y)
);

initial begin
    //waveform
    $dumpfile("waveform.vcd");
    $dumpvars(0, tb_nand_gate);

    //simulation
    $display("A | B | Y | TIME");
    $monitor("%b %b %b %t", a,b,y,$time);
    
    //combinations
    a=1'b0; b=1'b0; #10;
    a=1'b0; b=1'b1; #10;
    a=1'b1; b=1'b0; #10;
    a=1'b1; b=1'b1; #10;
    $finish;
end
endmodule