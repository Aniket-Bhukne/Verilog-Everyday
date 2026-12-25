module data_odd_p_generator (
    input [2:0] num,
    output p,
    output [3:0] num_with_p_bit
);
    // assign p = num[2] ^ num[1] ^ num[0];
    assign p =~(^num);
    assign num_with_p_bit ={num , p};
endmodule