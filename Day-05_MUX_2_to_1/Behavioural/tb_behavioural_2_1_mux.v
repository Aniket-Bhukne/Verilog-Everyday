`timescale 1ps/1ps
module tb_behavioural_2_1_mux;

reg [15:0] i0,i1;
reg s;
wire [15:0] y;

behavioural_2_1_mux dut(
.i0(i0),
.i1(i1),
.s(s),
.y(y)
);

initial begin
    $dumpfile("behavioural_2_1_waveform.vcd");
    $dumpvars(0,tb_behavioural_2_1_mux);

    $monitor("i0=%s | i1=%s | s=%b | y =%s | time=%0t", i0,i1,s,y,$time);

    i0="I0";
    i1="I1";

    s=1'b0; #10;
    s=1'b1; #10;
    $finish;
end
endmodule