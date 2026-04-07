`include "src/top.sv"
`default_nettype none

module top_tb;
//logic clk;
logic [3:0] bcd;
logic [6:0] seg7;

top top_inst 
(
    //.clk(clk),
    /** add additional signals */
    .bcd(bcd),
    .seg7(seg7)
);

//localparam CLK_PERIOD = 10 /** clk period */;
//always #(CLK_PERIOD/2) clk=~clk;

initial begin
    $dumpfile("build/top.vcd");
    $dumpvars(0, top_tb);
end

initial begin
    //clk<=1'b1;
    //#(CLK_PERIOD*3);
    // testbench logic goes below

    for(int i = 0; i < 16; i++) begin
        bcd = i;
        #10;
    end
    $finish;
end

endmodule
`default_nettype wire