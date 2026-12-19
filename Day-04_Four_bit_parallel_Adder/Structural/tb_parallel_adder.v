`timescale 1ps/1ps
module tb_parallel_adder;
reg [3:0] a,b;
reg cin;
wire [3:0] sum;
wire cout;
integer i;
reg [4:0] expected;

parallel_adder dut(
 .a(a),
 .b(b),
 .cin(cin),
 .cout(cout),
 .sum(sum)
);

initial begin
    $dumpfile("waveform.vcd");
    $dumpvars(0,tb_parallel_adder);

    $monitor("a=%b | b=%b | cin=%b | cout=%b| sum=%b| expected=%b",a,b,cin,cout,sum,expected);
    for(i=0;i<512;i++) begin
        {a,b,cin}=i[8:0];
        #10;
        expected=a+b+cin;

        if(expected!={cout,sum}) begin
            $display("ERROR");
        end else begin
            $display("Pass");
        end
    end
end
endmodule