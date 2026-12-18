module behavioural_half_sub(
   input a,b,
   output reg borrow,diff
);
always @(*) begin
   borrow=(~a) & b;
   diff= a ^ b ;
end
endmodule