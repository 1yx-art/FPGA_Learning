`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/12/14 10:06:04
// Design Name: 
// Module Name: led_run1_tb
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


module led_run1_tb();
    reg clk;
    reg reset_n;
    wire [7:0]led;

    led_run1 led_run1(
    .clk(clk),
    .reset_n(reset_n),
    .led(led)
    );

    
    initial begin
        clk=1;
    end
    always #10 clk=~clk;
    
    initial begin
        reset_n=0;
        # 201;
        reset_n=1;
        # 40_000_000;
        $stop;
    end
   
endmodule
