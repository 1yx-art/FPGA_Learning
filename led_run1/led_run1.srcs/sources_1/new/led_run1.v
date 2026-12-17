`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/12/14 09:52:18
// Design Name: 
// Module Name: led_run1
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


module led_run1(
    input reset_n,
    input clk,
    output reg [7:0]led
    );
    reg [24:0]counter;
    always @(posedge clk or negedge reset_n) begin
        if(!reset_n)
            counter<=0;
        else if(counter==25000-1)
            counter<=0;
        else
            counter<=counter+1;
    end

    always @(posedge clk or negedge reset_n) begin
        if(!reset_n)
            led<=8'b0000_0001;
        else if(counter==25000-1)
            led<={led[6:0],led[7]};
        else 
            led<=led;

    end






endmodule
