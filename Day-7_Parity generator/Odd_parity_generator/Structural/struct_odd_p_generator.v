module struct_odd_p_generator(
  input [2:0] num,
  output  p,
  output  [3:0] num_with_p_bit
);
    wire w1, p_bar;
    xor g1 (w1 , num[0] , num[1]);
    xor g2 (p , w1 , num[2]);
    not g3(p_bar , p);
    assign num_with_p_bit = { num , p_bar };
endmodule