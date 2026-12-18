//lets write self checking testbench
`timescale 1ns/1ps
module tb_dataflow_half_sub;
  reg a,b;
  reg [1:0] expected;
  wire diff,borrow;
  integer i;

dataflow_half_sub uut(
.a(a), 
.b(b),
.borrow(borrow),
.diff(diff)
  );

  initial begin
    $dumpfile("dataflow_halfSsub_waveform.vcd");
    $dumpvars(0, tb_dataflow_half_sub);

    $monitor("a=%b | b=%b | borrow=%b | diff=%b | expected=%b",a,b,borrow,diff,expected);

    //combination
    for(i=0; i<4 ; i++) begin
        {a,b}=i[1:0];
        expected = {1'b0,a} - {1'b0,b};
         #10;
        // expected=a-b; <- also works
        // expected = a - b;  // This also works.

/*
a and b are single-bit signals, meaning they can hold only 0 or 1.

Using {1'b0, a} extends a from 1 bit to 2 bits.
Similarly, {1'b0, b} extends b to 2 bits.

Suppose a = 0 and b = 1:

{1'b0, a} - {1'b0, b}
       = 00 - 01
       = 11 (2's complement representation)

Here:
expected[1] = Borrow
expected[0] = Difference

Since expected stores both Borrow and Difference,
we use 2-bit operands to explicitly preserve the
borrow information in the subtraction result.
*/
        if(expected != {borrow,diff}) begin
            $display("ERROR! Borrow=%b | diff=%b | expected=%b", borrow,diff,expected);
        end
    end

    $finish;
  end
endmodule