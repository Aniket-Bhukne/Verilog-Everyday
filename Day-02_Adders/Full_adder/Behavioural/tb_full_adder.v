`timescale 1ps/1ps
module tb_full_adder;
    reg a,b,cin;
    wire sum,cout;
    integer i; // we will use this for aproch 2
    reg [1:0] expected; // we will use this for aproch 2 for self cheching
    full_adder uut(
.a(a),
.b(b),
.cin(cin),
.sum(sum),
.cout(cout)
    );
    initial begin
        $dumpfile("full_adder_waveform.vcd");
        $dumpvars(0, tb_full_adder);

        $display("A|B|Cin|Cout|SUM|expected");
        $monitor("%b %b %b %b %b %b", a,b,cin,cout,sum,expected);

        //approach 1: Manual combinations
        /*
        a=1'b0; b=1'b0; cin=1'b0; #10;
        a=1'b0; b=1'b0; cin=1'b1; #10;
        a=1'b0; b=1'b1; cin=1'b0; #10;
        a=1'b0; b=1'b1; cin=1'b1; #10;
        a=1'b1; b=1'b0; cin=1'b0; #10;
        a=1'b1; b=1'b0; cin=1'b1; #10;
        a=1'b1; b=1'b1; cin=1'b0; #10;
        a=1'b1; b=1'b1; cin=1'b1; #10;
        */

        //aaproach 2: Using concatenation and for loop
        //join multiple signals or bits, the operation is called Concatenation.
        for(i=0 ; i<8 ; i++) begin
            //integer in verilog is by default 32 bit signed variale 
            //so i=6 means 000000000000000000000000000000000110
            //but we want its 3bits only, hence i[2:0]
            //writing i=6 will also produce same result
            {a,b,cin}=i[2:0];  //We are joining these three bits
            // i =0  {a,b,cin}=3 'b000;
            expected=a+b+cin;
            #10;
           
            if({cout,sum}!=expected) begin
                //cout before because whever carry is genetrated i will be at higher bit
                $display("ERROR! Sum=%b Cout=%b Expected=%b",sum,cout,expected);
            end
        end
        $finish;
    end

endmodule