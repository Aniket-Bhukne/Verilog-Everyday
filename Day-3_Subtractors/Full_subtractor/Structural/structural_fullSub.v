module structural_fullSub (
    input a,b,bin,
    output bout,diff
);
    wire w1,w2,a_bar, w3,w4,w5;
    //diff
    xor g1(w1 , a , b);
    xor g2(diff , w1 , bin);

    //bout
    not g3(a_bar , a);
    and g4(w2 , a_bar ,bin);
    and g5(w3 , a_bar , b);
    and g6(w4 , b , bin);
    or g7(w5 , w3 , w4 );
    or g8(bout , w2 , w5);
endmodule