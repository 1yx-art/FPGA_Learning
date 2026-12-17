`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/12/03 17:05:13
// Design Name: 
// Module Name: test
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


module test();
    reg a,b;
    wire [5:0]y;

    gates2 fji(
        .a(a),
        .b(b),
        .y(y)
    );

    initial begin
        a=0;b=0;
        # 100;
        a=0;b=1;
        # 100;
        a=1;b=0;
        # 100;
        a=1;b=1;
        # 100;
        $finish;
    end



endmodule
