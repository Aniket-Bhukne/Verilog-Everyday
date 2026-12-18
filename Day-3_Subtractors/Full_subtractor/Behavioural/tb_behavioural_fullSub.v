`timescale 1ns/1ps
module tb_behavioural_fullSub;
reg a,b,bin;
wire diff, bout;
integer i;
reg [1:0] expected;

behavioural_fullSub dut(
.a(a),
.b(b),
.bin(bin),
.diff(diff),
.bout(bout)
);

initial begin
    $dumpfile("behav_fullSub_waveform.vcd");
    $dumpvars(0 , tb_behavioural_fullSub);

    $monitor("a=%b | b=%b | bin=%b | bout=%b | diff=%b ",a,b,bin,bout,diff);

    for(i=0 ; i<8 ; i++) begin
        {a , b , bin } = i[2:0];
        expected = ({1'b0 , a } - {1'b0 , b } - {1'b0 , bin});
        #10;

        if(expected!={bout , diff}) begin
            $display("Error, bout=%b diff=%b expected=%b",bout,diff,expected);
        end
    end
    $finish;
end
endmodule