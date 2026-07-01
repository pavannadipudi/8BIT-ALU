`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 30.06.2026 11:20:51
// Design Name: 
// Module Name: alu8bit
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


module alu8bit(input [7:0]a,b, input [3:0]sel, output reg [7:0]y,output reg carry);
always @(*)
begin
 carry = 1'b0;
 case(sel)
 4'b0000 : {carry,y} = a + b;
 4'b0001 : {carry,y} = a - b;
 4'b0010 : y = a*b;
 4'b0011 : y = a/b;
 4'b0100 : {carry,y} = a + 1;
 4'b0101 : {carry,y} = b - 1;
 4'b0110 : y = a & b;
 4'b0111 : y = a | b;
 4'b1000 : y = ~a;
 4'b1001 : y = ~(a & b);
 4'b1010 : y = ~(a | b);
 4'b1011 : y = a ^ b;
 4'b1100 : y = ~(a ^ b);
 4'b1101 : y = (a==b) ? 8'd1 : 8'd0;
 4'b1110 : y = a << 1;
 4'b1111 : y = a >> 1;
 default : y = 8'h00;
 endcase
end
endmodule
