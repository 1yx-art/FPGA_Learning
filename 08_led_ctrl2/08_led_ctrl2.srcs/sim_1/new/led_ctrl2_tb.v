`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/12/18 18:21:26
// Design Name: 
// Module Name: led_ctrl2_tb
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


module led_ctrl2_tb();
    reg clk;
    reg reset_n;
    wire led;
    led_ctrl2#(
        .multiply(1)
    )
    u_led_ctrl2(
        .clk(clk),
        .reset_n(reset_n),
        .led(led)
    );
    initial clk=1;
    always #10 clk<=!clk;

    initial begin
        reset_n=0;
        # 201
        reset_n=1;
        # 5000_000
        $stop;
    end



endmodule
