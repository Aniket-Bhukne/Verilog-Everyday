module full_adder (
    input a,b,cin,
    output cout,sum
);
    assign sum = a ^ b ^ cin; 
    assign cout= (a&b) | (b&cin) | (a&cin);
endmodule

module parallel_adder(
  input [3:0]a,b,
  input cin,
  output cout,
  output [3:0]sum
);
   wire c1,c2,c3;
    /*full_adder FA0(a[0] , b[0] , cin , c1 , sum[0]);
    This is positional port connections:
    Verilog binds those strictly by order, not by names
    Right now, full_adder has output cout, sum, so c1 goes to cout and sum[0] 
    goes to sum. this works but its not flexible*/

    //Named connections bind by port identifier, 
    //so reordering ports in full_adder doesn't break parallel_adder
   full_adder FA0(.a(a[0]) , .b(b[0]) , .cin(cin) , .cout(c1) , .sum(sum[0]));
   full_adder FA1(.a(a[1]) , .b(b[1]) , .cin(c1) , .cout(c2) , .sum(sum[1]));
   full_adder FA2(.a(a[2]) , .b(b[2]) , .cin(c2) , .cout(c3) , .sum(sum[2]));
   full_adder FA3(.a(a[3]) , .b(b[3]) , .cin(c3) , .cout(cout) , .sum(sum[3]));
endmodule