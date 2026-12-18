`timescale 1ps/1ps
module tb_structural_halfSub;
reg a,b;
wire diff,borrow;
integer i;
reg [1:0] expected;

structural_halfSub uut(
.a(a),
.b(b),
.diff(diff),
.borrow(borrow)
);
  initial begin
    $dumpfile("structural_halfSubs_waveform.vcd");
    $dumpvars(0,tb_structural_halfSub);

    $monitor("a=%b | b=%b | borrow=%b | diff=%b |Expeacted=%b", a,b,borrow,diff,expected);

    for(i=0; i<4; i++) begin
        {a,b}=i[1:0];
        expected=({1'b0 , a} - {1'b0 , b});
        #10;
        if(expected!={borrow, diff}) begin
            $display("ERROR, Borrow=%b | diff=%b | expected=%b",borrow,diff,expected);
        end
    end
           $finish;
  end
endmodule