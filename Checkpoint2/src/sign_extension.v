`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 28.03.2024 21:46:18
// Design Name: 
// Module Name: sign_extension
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


module sign_extension(
//input wire clock,
input wire [1:0] input_immediate,
output reg [7:0] output_immediate
    );
    always @(input_immediate) begin
        output_immediate = {6'b000000, input_immediate}; 
    end
//    always @(posedge clock) begin
//        output_immediate = {6'b000000, input_immediate}; 
//    end
endmodule
