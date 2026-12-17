module half_adder(
  input n1,input n2, output sum, output carry
);
  assign sum=n1^n2;
  assign carry=n1&n2;
endmodule