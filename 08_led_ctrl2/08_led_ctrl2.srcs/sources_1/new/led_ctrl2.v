`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/12/18 17:42:50
// Design Name: 
// Module Name: led_ctrl2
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


module led_ctrl2#(
    parameter multiply = 1000
)(
    input clk,
    input reset_n,
    output reg led
    );

    reg [23:0] counter;
    always @(posedge clk or negedge reset_n) begin
        if(!reset_n)
            counter<=0;
        else if(counter==12500*multiply-1)
            counter<=0;
        else
            counter<=counter+1;
    end

    reg [3:0] counter1;
    always @(posedge clk or negedge reset_n) begin
        if(!reset_n)
            counter1<=0;
        else if(counter==12500*multiply-1) 
        begin
        if(counter1==9)
            counter1<=0;
        else
            counter1<=counter1+1;
        end
        else
            counter1<=counter1;
    end

    always @(posedge clk or negedge reset_n) begin
        if(!reset_n)
            led<=0;
        /* else if(counter1==0)
            led<=1;
        else if(counter1==1||counter1==2)
            led<=0;
        else if(counter1==3||counter1==4||counter1==5)
            led<=1;
        else
            led<=0; */
        case (counter1)
            0:led<=1;
            1:led<=0;
            2:led<=0;
            3:led<=1;
            4:led<=1;
            5:led<=1;
            6:led<=0;
            7:led<=0;
            8:led<=0;
            9:led<=0;
            default: led<=0;//只规定了10段，但是counter1取值 0-15
        endcase
    end

endmodule
