`timescale 1ns / 1ns
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/12/13 13:22:44
// Design Name: 
// Module Name: led_run_tb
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


module led_run_tb();
    reg clk;
    reg reset_n;
    wire [7:0]led;

    led_run3 u_led_run3(
    .clk(clk),
    .reset_n(reset_n),
    .led(led)
    );
    defparam u_led_run3.MCNT=250000-1;
    
    initial begin
        clk=1;
    end
    always #10 clk=~clk;
    
    initial begin
        reset_n=0;
        # 201;
        reset_n=1;
    //   # 2000_000_000;
    //   # 2000_000_000;
        # 40_000_000;
        $stop;
    end

endmodule
