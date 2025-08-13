`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 21.03.2024 20:18:23
// Design Name: 
// Module Name: instruction_memory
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


module instruction_memory(
input wire clock,
input wire reset,
input wire [7:0] instruction_address,
output reg [7:0] instruction
    );
    
    reg [7:0] instruction_mem[0:255];
    
    always @(posedge reset) begin
        instruction_mem[0] <= 8'b11000000;
        instruction_mem[1] <= 8'b00000100;
        instruction_mem[2] <= 8'b00010001;
        instruction_mem[3] <= 8'b00011110;
        instruction_mem[4] <= 8'b00101111;
        instruction_mem[5] <= 8'b10111110;
        instruction_mem[6] <= 8'b11011101;
        instruction_mem[7] <= 8'b01000101;
        instruction_mem[255] <= 8'b11000000;
        end
    always @(instruction_address) begin
        instruction = instruction_mem[instruction_address];
    end
    
endmodule
