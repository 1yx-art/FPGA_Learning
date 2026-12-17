`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/12/04 10:28:25
// Design Name: 
// Module Name: decoder_3_8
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


module decoder_3_8(
    input a0,
    input a1,
    input a2,
    output reg y0,
    output reg y1,
    output reg y2,
    output reg y3,
    output reg y4,
    output reg y5,
    output reg y6,
    output reg y7
    );
    always @(*) 
        case ({a2,a1,a0})
            3'd0: {y7,y6,y5,y4,y3,y2,y1,y0}=8'b0000 0001;
            3'd1: {y7,y6,y5,y4,y3,y2,y1,y0}=8'b0000 0010;
            3'd2: {y7,y6,y5,y4,y3,y2,y1,y0}=8'b0000 0100;
            3'd3: {y7,y6,y5,y4,y3,y2,y1,y0}=8'b0000 1000;
            3'd4: {y7,y6,y5,y4,y3,y2,y1,y0}=8'b0001 0000;
            3'd5: {y7,y6,y5,y4,y3,y2,y1,y0}=8'b0010 0000;
            3'd6: {y7,y6,y5,y4,y3,y2,y1,y0}=8'b0100 0000;
            3'd7: {y7,y6,y5,y4,y3,y2,y1,y0}=8'b1000 0000;
            default: {y7,y6,y5,y4,y3,y2,y1,y0}=8'b0000 0000;
        endcase

endmodule
