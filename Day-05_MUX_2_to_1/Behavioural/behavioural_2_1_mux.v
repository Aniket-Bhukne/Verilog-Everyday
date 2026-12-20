module behavioural_2_1_mux (
    input [15:0] i0,i1,
    input s,
    output reg [15:0] y
);
    always @(*) begin
        case (s)  // here case is keyword and sel is user defined expression
            1'b0 : y=i0;
            1'b1 : y=i1;
            default: y = 0; //if s= x or z 
        endcase
    end
endmodule