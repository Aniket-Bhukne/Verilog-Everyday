`timescale 1ps/1ps
module tb_MUX_4isTo1_using_2isTo1;
reg [15:0]i0,i1,i2,i3;
reg [1:0]s;
wire [15:0]y ;

MUX_4isTo1_using_2isTo1 dut(
.i0(i0),.i1(i1),.i2(i2),.i3(i3),.s(s),.y(y)
);
initial begin
    $dumpfile("waveform.vcd");
    $dumpvars(0 , tb_MUX_4isTo1_using_2isTo1);
    
    $monitor("I0=%s|I1=%s|I2=%s|I3=%s|s0=%b|s1=%b|y=%s",i0,i1,i2,i3,s[0],s[1],y); 
    //if wrote s=2'00 | .s(s) will interpreteate it like s={s[1] , s[0]} so 
    //s=2'b00 -> s={s[1] , s[0]} = 00
    //s=2'b01 -> s={s[1] , s[0]} = 01  here s0 is 0
    //s=2'b10 -> s={s[1] , s[0]} = 10
    //s=2'b11 -> s={s[1] , s[0]} = 11
    i0="I0"; i1="I1"; i2="I2"; i3="I3"; s[0]=0;s[1]=0; #10;
    i0="I0"; i1="I1"; i2="I2"; i3="I3"; s[0]=0;s[1]=1; #10;
    i0="I0"; i1="I1"; i2="I2"; i3="I3"; s[0]=1;s[1]=0; #10;
    i0="I0"; i1="I1"; i2="I2"; i3="I3"; s[0]=1;s[1]=1; #10;
  
    $finish;
end
endmodule