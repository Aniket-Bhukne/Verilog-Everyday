`timescale 1ps/1ps
module tb_even_p_generator;
reg [2:0] num;
wire p;
wire [3:0]num_with_p_bit ;
integer i;

struct_even_p_generator dut(
.num(num),
.p(p),
.num_with_p_bit(num_with_p_bit)
);

initial begin
    $monitor("NUM=%b | P=%b | OUTPUT=%b",num,p,num_with_p_bit);
    //combinations
   for(i=0; i<8 ; i++) begin
    num=i[2:0];
    #10;
    end
    $finish;

end
initial begin 
    $dumpfile("waveform.vcd");
    $dumpvars(0 , tb_even_p_generator );
end
endmodule
