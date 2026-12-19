//self checking test bench
`timescale 1ps/1ps
module tb_parallel_adder;
reg [3:0]a,b ;
reg cin;
wire cout;
wire [3:0]sum ;
integer i;
reg [4:0]expected;

parallel_adder dut(
.a(a),
.b(b),
.cin(cin),
.cout(cout),
.sum(sum)
);

initial begin
    $dumpfile("4_bit_parallelAdder_waveform.vcd");
    $dumpvars(0,tb_parallel_adder);

    $monitor("a=%b | b=%b | cin=%b | cout=%b | sum=%b | expected=%b",a,b,cin,cout,sum,expected);

    for (i =0 ; i<512 ; i++ ) begin
        {a,b,cin}=i[8:0];
        expected=a+b+cin;
        #10;
    
    if({cout,sum}!=expected) begin
        $display("Error");
    end
    else begin
        $display("PASS");
    end
    end
    $finish;
end
endmodule