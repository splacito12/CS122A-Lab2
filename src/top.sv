`include "src/adder.sv"
`include "src/decoder.sv"

module top (
    /** Input Ports */
    input wire [3:0] val1,
    input wire [3:0] val2,

    /** Output Ports */
    output logic [7:0] seg7
);

logic [4:0] res;

/** Logic */
//we need to instantiate the adder
adder adder_inst(
    .val1(val1),
    .val2(val2),
    .res(res)
);

//now we have to instantiate the decoder as well
decoder decoder_inst(
    .bcd(res[3:0]),
    .seg7(seg7[6:0])
);

//now for the overflow(decimal)
//according to the schematic
assign seg7[7] = res[4];

endmodule