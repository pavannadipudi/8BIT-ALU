`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 30.06.2026 11:43:38
// Design Name: 
// Module Name: alu8bit_tb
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


module alu8bit_tb;
reg [7:0]a,b;
reg [3:0]sel;
wire carry;
wire [7:0]y;
alu8bit uut(.a(a),.b(b),.sel(sel),.carry(carry),.y(y));
initial begin
a = 8'b00000100;
b = 8'b00000011;
sel = 4'b0000; #10;
sel = 4'b0001; #10;
sel = 4'b0010; #10;
sel = 4'b0011; #10;
sel = 4'b0100; #10;
sel = 4'b0101; #10;
sel = 4'b0110; #10;
sel = 4'b0111; #10;
sel = 4'b1000; #10;
sel = 4'b1001; #10;
sel = 4'b1010; #10;
sel = 4'b1011; #10;
sel = 4'b1100; #10;
sel = 4'b1101; #10;
sel = 4'b1110; #10;
sel = 4'b1111; #10;
$finish;
end
endmodule
