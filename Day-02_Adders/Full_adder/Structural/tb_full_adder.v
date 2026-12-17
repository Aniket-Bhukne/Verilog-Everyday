//here i will write simple testbench not like self checking testbench 
//we did for behavioural and dataflow

module tb_full_adder;
reg a,b,cin;
wire sum,cout;
integer i;
full_adder dut(
.a(a),
.b(b),
.cin(cin),
.sum(sum),
.cout(cout)
);

initial begin
    $dumpfile("full_adder_waveform.vcd");
    $dumpvars(0, tb_full_adder);

    $display("A | B | Cin | Cout | SUM ");
    $monitor("%b %b %b %b %b",a,b,cin,cout,sum);

    for(i=0; i<8 ; i++) begin
        {a,b,cin}=i[2:0];
        #10;
    end
    $finish;
end
endmodule