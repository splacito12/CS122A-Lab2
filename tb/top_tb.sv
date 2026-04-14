`include "src/top.sv"

module top_tb;
//logic clk;
logic [3:0] val1;
logic [3:0] val2;
logic [7:0] seg7;

top top_inst (
    //.clk(clk),
    /** add additional signals */
    .val1(val1),
    .val2(val2),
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
    val1 = 4'd0;
    val2 = 4'd0;
    #10;

    val1 = 4'd1;
    val2 = 4'd3;
    #10;

    val1 = 4'd4;
    val2 = 4'd6;
    #10;

    val1 = 4'd2;
    val2 = 4'd2;
    #10;

    //overflow test
    val1 = 4'd8;
    val2 = 4'd10;
    #10;

    val1 = 4'd15;
    val2 = 4'd2;
    #10;

    $finish;
end

endmodule
