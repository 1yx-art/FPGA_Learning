`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/12/18 17:00:57
// Design Name: 
// Module Name: led_ctrl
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


module led_ctrl(
    input clk,
    input reset_n,
    output reg led
    );

    reg [25:0] counter;
    always @(posedge clk or negedge reset_n) begin
        if(!reset_n)
            counter<=0;
        else if(counter==50_000_000-1)
            counter<=0;
        else
            counter<=counter+1;
    end

    always @(posedge clk or negedge reset_n) begin
        if(!reset_n)
            led<=0;
        else if(counter==0)
            led<=1;
        else if(counter==12500000)
            led<=0;
        else 
            led<=led;
    end


endmodule
