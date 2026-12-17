//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/12/13 11:50:36
// Design Name: 
// Module Name: led_run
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


module led_run(
    input clk,
    input reset_n,
    output reg [7:0]led

    );

    //输入晶振50MHz，T=20ns；
    //计时500ms,需要计counter=500*1000000/20=25000_000次;
    //即25000000个T。

    //计数器：来一个上升沿，counter+1，计满清零
    reg [24:0]counter;
    always @(posedge clk or negedge reset_n) begin
        if(!reset_n)
            counter<=0;
    //   else if(counter==25000000-1)
         else if(counter==25000-1)
            counter<=0;
        else
            counter<=counter+1;
    end


    //led移位：来一个上升沿，led状态不变，计满500ms移位
    //移位注意：移到1000_0000时得限定一下。
    always @(posedge clk or negedge reset_n) begin
        if(!reset_n)
            led<=8'b0000_0001;
   //    else if(counter==25000000-1)   计满500ms的状态
        else if(counter==25000-1)
        begin
            if(led==8'b1000_0000||led==8'b0000_0000)
                led<=8'b0000_0001;
            else
                led<=led<<1;
        end 
        else
            led<=led;
    end




endmodule
