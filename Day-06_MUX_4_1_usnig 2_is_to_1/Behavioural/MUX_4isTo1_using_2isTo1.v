//behavioural
module mux_2_isTo_1 (
    input [15:0] a,b,
    input select,
    output reg [15:0] out

);
always @(*) begin
        case (select)
        1'b0 : out= a;
        1'b1 : out=b; 
        //d0 ??
        default: out = 16'd0;
    endcase
end
endmodule

module MUX_4isTo1_using_2isTo1(
   input [15:0]i0,i1,i2,i3,
   input [1:0]s,
   output [15:0]y
); 
        wire [15:0] mux_1;
        wire [15:0] mux_2;
        mux_2_isTo_1 m1(.a(i0) , .b(i1) , .select(s[1]), .out(mux_1));
        mux_2_isTo_1 m2(.a(i2) , .b(i3) , .select(s[1]), .out(mux_2));
        mux_2_isTo_1 final_m(.a(mux_1) , .b(mux_2) , .select(s[0]), .out(y));
endmodule