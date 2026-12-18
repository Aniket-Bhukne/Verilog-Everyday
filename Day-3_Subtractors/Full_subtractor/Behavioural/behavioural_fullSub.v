module behavioural_fullSub (
    input a,input b, bin,
    output reg bout, diff
);
    always @(*) begin
        diff = a ^ b ^ bin;
        bout = (~a & bin) | (~a & b) | (b & bin);
    end
endmodule