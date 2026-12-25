module struct_even_p_generator(
  input [2:0] num,
  output  p,
  output  [3:0] num_with_p_bit
);
    wire w1;
    xor g1 (w1 , num[0] , num[1]);
    xor g2 (p , w1 , num[2]);
    assign num_with_p_bit = { num , p };
endmodule