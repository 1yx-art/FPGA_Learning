`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/12/18 16:13:17
// Design Name: 
// Module Name: led_sum_tb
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


module led_sum_tb();
    reg clk;
    reg reset_n;
    wire [3:0]led;

    led_sum led_sum_1(
    .clk(clk),
    .reset_n(reset_n),
    .led(led)
    );
    //设置激励信号（时钟信号：T=20ns方波信号）
    initial begin
        clk=1;
    end
    always #10 clk=~clk;
    //
    initial begin
        reset_n=0;
        # 201;
        reset_n=1;
        # 2000000000;
        $stop;
    end

endmodule