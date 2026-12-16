module and_gate_behavioural(input a, input b, output reg y);
always@(*) begin
    y=a&b;
end
endmodule
