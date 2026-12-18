module structural_halfSub(
   input a,b,
    output diff,borrow
);  
     wire a_bar;
     xor g1(diff, a , b);
     not g2(a_bar, a);
     and g3(borrow , a_bar , b);
endmodule 

