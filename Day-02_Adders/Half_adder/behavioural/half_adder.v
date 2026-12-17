module half_adder (
    input n1,input n2,
    output reg carry, output reg sum
);
    always@(*) begin
        sum=n1^n2;
        carry=n1&n2;
    end
endmodule