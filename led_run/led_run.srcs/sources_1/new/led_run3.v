
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/12/14 10:40:43
// Design Name: 
// Module Name: led_run2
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


module led_run3(
    input clk,
    input reset_n,
    output wire [7:0]led//wire–Õ
    );
    
    parameter MCNT =25000000-1 ;
    reg [24:0]counter;
    always @(posedge clk or negedge reset_n) begin
        if(!reset_n)
            counter<=0;
    //   else if(counter==25000000-1)
         else if(counter==MCNT)
            counter<=0;
        else
            counter<=counter+1;
    end 

    reg [2:0]counter2;
    always @(posedge clk or negedge reset_n) begin
        if(!reset_n)
            counter2<=0;
        else if(counter==MCNT)
            counter2<=counter2+1;
        else
            counter2<=counter2;
    end

    decoder_3_8 u_decoder_3_8(
        .a(counter2),
        .y(led)
    );



endmodule
