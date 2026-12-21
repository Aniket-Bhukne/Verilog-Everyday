module MUX_2_isTo_1(
input [15:0] a,b,
input  select,
output [15:0] out
);
  
  assign out = select ? b : a;
endmodule

module MUX_4_isTo_1_using_2isTO1(
input [15:0] i0,i1,i2,i3,
input [1:0] s,
output [15:0] y
);
wire [15:0] mux_1;
wire [15:0]mux_2;
MUX_2_isTo_1 m1(.a(i0) , .b(i1) , .select(s[1]), .out(mux_1)); 
MUX_2_isTo_1 m2(.a(i2) , .b(i3) , .select(s[1]), .out(mux_2)); 
MUX_2_isTo_1 m3(.a(mux_1) , .b(mux_2) , .select(s[0]), .out(y)); 
endmodule