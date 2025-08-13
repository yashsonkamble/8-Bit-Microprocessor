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
input wire [7:0] instruction_address,
output reg [7:0] instruction
    );
    
    reg [7:0] instruction_mem[0:255];
    
    initial
        begin
            $readmemb("instruction_file.txt", instruction_mem);
        end
    
    always @(posedge clock) begin
        instruction = instruction_mem[instruction_address];
    end
//    always @(instruction_address) begin
//        instruction = instruction_mem[instruction_address];
//    end
    
endmodule
