module full_adder(
  input a,b,cin,
  output cout,sum
); 
 wire w1,w2,w3,w4,w5;
  xor g1(w1 , a , b);
  xor g2(sum , w1 , cin);
  and g3(w2, a,b);
  and g4(w3 , b, cin);
  and g5(w4,a,cin);

  or g6(w5 , w2,w3);
  or g7(cout , w5 , w4);
endmodule

module parallel_adder(
input [3:0]a,b,
input cin,
  output [3:0]sum,
  output cout
);
wire c1,c2,c3;
full_adder FA0(.a(a[0]) , .b(b[0]), .cin(cin) , .cout(c1), .sum(sum[0]));
full_adder FA1(.a(a[1]) , .b(b[1]), .cin(c1) , .cout(c2), .sum(sum[1]));
full_adder FA2(.a(a[2]) , .b(b[2]), .cin(c2) , .cout(c3), .sum(sum[2]));
full_adder FA3(.a(a[3]) , .b(b[3]), .cin(c3) , .cout(cout), .sum(sum[3]));
endmodule