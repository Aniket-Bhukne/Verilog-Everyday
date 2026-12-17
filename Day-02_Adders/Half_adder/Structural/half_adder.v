module half_adder(
input n1,input n2, output sum, output carry
);
xor g1(sum, n1, n2);
and g2(carry, n1, n2);
endmodule