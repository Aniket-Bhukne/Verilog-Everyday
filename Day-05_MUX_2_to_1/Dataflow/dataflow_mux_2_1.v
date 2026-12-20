module dataflow_mux_2_1 (
    input [15:0] i0,i1, 
    // two, 16 bit inputs(they are character input and each character is of 8 bit)
    input s,  // select
    output [15:0] y
);  
   // y = (s' x i0)+(s x i1)
    assign y = ({16{~s}} & i0) | ({16{s}} & i1);
endmodule