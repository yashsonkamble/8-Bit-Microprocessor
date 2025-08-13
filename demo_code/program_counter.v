`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 14.03.2024 17:02:16
// Design Name: 
// Module Name: program_counter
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

module program_counter(
input wire clock,
input wire reset,
output reg [7:0] instruction_address
);
    always @(posedge clock or posedge reset) begin
        if (reset == 1'b1) begin
            instruction_address = 8'b11111111;        
        end
        else begin
            instruction_address = instruction_address + 8'b00000001;
        end
    end
endmodule
