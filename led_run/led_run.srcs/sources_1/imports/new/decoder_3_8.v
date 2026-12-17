
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/12/04 10:28:25
// Design Name: 
// Module Name: decoder_3_8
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


module decoder_3_8(
    input [2:0]a,
    output reg [7:0]y
    );
    always @(*) 
        case (a)
            3'd0: y=8'b00000001;
            3'd1: y=8'b00000010;
            3'd2: y=8'b00000100;
            3'd3: y=8'b00001000;
            3'd4: y=8'b00010000;
            3'd5: y=8'b00100000;
            3'd6: y=8'b01000000;
            3'd7: y=8'b10000000;
            default: y=8'b00000000;
        endcase

endmodule
