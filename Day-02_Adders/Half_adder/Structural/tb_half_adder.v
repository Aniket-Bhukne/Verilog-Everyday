`timescale 1ps/1ps
module tb_half_adder;
reg n1,n2;
wire sum,carry;

half_adder uut(
   .n1(n1),
   .n2(n2),
   .sum(sum),
   .carry(carry)
);

initial begin
    $dumpfile("waveform.vcd");
    $dumpvars(0, tb_half_adder);

    $monitor("n1=%b|n2=%b|Sum=%b|Carry=%b|Time=%0t", n1,n2,sum,carry,$time);

    n1=1'b0;n2=1'b0;#10;
    n1=1'b0;n2=1'b1;#10;
    n1=1'b1;n2=1'b0;#10;
    n1=1'b1;n2=1'b1;#10;
end
endmodule