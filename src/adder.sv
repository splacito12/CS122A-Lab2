module adder(
    //inputs
    input wire [3:0] val1,
    input wire [3:0] val2,

    //outputs
    output logic [4:0] res
);

//logic
always @(*) begin
    res = val1 + val2;
end

endmodule