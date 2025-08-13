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
//            instruction_mem[0] <= 8'b00_10_00_10;
//            instruction_mem[1] <= 8'b00_01_01_00;
//            $readmemb("instruction_file.txt", instruction_mem);
            instruction_mem[0] = 8'b00011000;
            instruction_mem[1] = 8'b10011110;
            instruction_mem[2] = 8'b01001110;
            instruction_mem[3] = 8'b00001101;
            instruction_mem[4] = 8'b11101011;
            instruction_mem[5] = 8'b00111011;
            instruction_mem[6] = 8'b00010010;
            instruction_mem[7] = 8'b00110100;
            instruction_mem[8] = 8'b01000100;
            instruction_mem[9] = 8'b11000000;
//            instruction_mem[10] = 8'b00000000;
//            instruction_mem[11] = 8'b10000011;
//            instruction_mem[12] = 8'b01100011;
//            instruction_mem[13] = 8'b00101000;
            
        end
    
    always @(instruction_address) begin
        instruction = instruction_mem[instruction_address];
    end
    
endmodule

// always posedge clock
// initial block removed non blocking assignment
