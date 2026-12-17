`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/12/04 14:33:34
// Design Name: 
// Module Name: decoder_3_8_tb
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module decoder_3_8_tb();
    reg a0,
    reg a1,
    reg a2,
    wire y0,
    wire y1,
    wire y2,
    wire y3,
    wire y4,
    wire y5,
    wire y6,
    wire y7

    decoder_3_8 ymq(
        .a0(a0),
        .a1(a1),
        .a2(a2),
        .y0(y0),
        .y1(y1),
        .y2(y2),
        .y3(y3),
        .y4(y4),
        .y5(y5),
        .y6(y6),
        .y7(y7)
    );

    initial begin
        a2=0;a1=0;a0=0;
        # 100;
        a2=0;a1=0;a0=1;
        # 100;
        a2=0;a1=1;a0=0;
        # 100;
        a2=0;a1=1;a0=1;
        # 100;
        a2=1;a1=0;a0=0;
        # 100;
        a2=1;a1=0;a0=1;
        # 100;
        a2=1;a1=1;a0=0;
        # 100;
        a2=1;a1=1;a0=1;
        # 100;
        #finish;
    end
endmodule
