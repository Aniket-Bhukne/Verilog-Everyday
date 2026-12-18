module dataflow_fullSub (
    input a,b,bin,
    output bout,diff
);
    assign bout=(~a & bin)|(~a & b ) |(b&bin);
    assign diff=a^b^bin;
endmodule