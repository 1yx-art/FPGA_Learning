`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/12/04 15:16:26
// Design Name: 
// Module Name: dff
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


module dff#(
    parameter MCONT = 25000000-1
)(
    input clk,
    input reset_n,
    output reg led
    );

    reg [24:0]counter ;

    always @(posedge clk or negedge reset_n) begin
        if(!reset_n)
        counter<=0;
        else if(counter==MCONT)
        counter<=0;
        else
        counter<=counter+1'd1;
    end

    always @(posedge clk or negedge reset_n) begin
        if(!reset_n)
        led<=1'b0;
        else if(counter==MCONT)
        led<=!led;
    end

endmodule
