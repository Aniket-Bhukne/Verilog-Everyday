`timescale 1ps/1ps
module tb_full_adder;
reg a,b,cin;
output sum,cout;
integer i;
reg [1:0] expected;

full_adder ddt(//design under test
  .a(a),
  .b(b),
  .cin(cin),
  .cout(cout),
  .sum(sum)
);

initial begin
     $dumpfile("full_adder_waveform.vcd");
   $dumpvars(0, tb_full_adder);

   $display("A | B | Cin | Cout | Sum | Expected");
   $monitor("%b %b %b %b %b %b", a, b, cin,cout,sum,expected);

   for(i=0 ; i<8 ; i++) begin
    {a,b,cin}=i[2:0];
    expected=a+b+cin;
    #10;
    if({cout,sum}!=expected) begin
        $display("ERROR! Cout=%b Sum=%b Expected=%b",cout,sum,expected);
    end
   end
  $finish;
end
endmodule