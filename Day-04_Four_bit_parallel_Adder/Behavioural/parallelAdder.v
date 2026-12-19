module full_adder (
    input a,b,cin,
    output reg sum,cout
);
    always @(*) begin
        sum = a ^ b ^ cin;
        cout= (a&b) | (b&cin) | (a&cin);
    end
endmodule

module parallelAdder(
   input [3:0] a,b,
   input cin,
   output [3:0]sum,
   output cout
);
wire c1,c2,c3;
full_adder FA0(.a(a[0]) , .b(b[0]) , .cin(cin) , .cout(c1) , .sum(sum[0]));
full_adder FA1(.a(a[1]) , .b(b[1]) , .cin(c1) , .cout(c2) , .sum(sum[1]));
full_adder FA2(.a(a[2]) , .b(b[2]) , .cin(c2) , .cout(c3) , .sum(sum[2]));
full_adder FA3(.a(a[3]) , .b(b[3]) , .cin(c3) , .cout(cout) , .sum(sum[3]));
endmodule