
module tb_behavioural_half_sub;
reg a,b;
wire borrow,diff;

behavioural_half_sub uut(
.a(a),
.b(b),
.borrow(borrow),
.diff(diff)
);

initial begin
    $dumpfile("behavioural_half_sub_waveform.vcd");
    $dumpvars(0, tb_behavioural_half_sub);

    $monitor("a=%b | b=%b | borrow=%b | diff=%b", a,b,borrow,diff); 

    //combinations
    {a,b}=2'b00; #1;
    {a,b}=2'b01; #1;
    {a,b}=2'b10; #1;
    {a,b}=2'b11; #1;
    $finish;

end
endmodule