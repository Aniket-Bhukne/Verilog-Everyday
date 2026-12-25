module beh_odd_p_generator(
  input [2:0] num,
  output reg p,
  output reg [3:0] num_with_p_bit
);
always @(*) begin
    p = ~(^num);
    num_with_p_bit={ num , p };
end
endmodule