`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 30.03.2024 19:57:00
// Design Name: 
// Module Name: arithmetic_logic_unit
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


module arithmetic_logic_unit(
//input wire clock,
input wire [7:0] input0,
input wire [7:0] input1,
input wire [2:0] signal,
output reg [7:0] alu_output
    );
    initial
    begin
        alu_output = 8'b00000000;
    end
//    always @(posedge clock) begin
    always @(*) begin
        case(signal)
            3'b000, 3'b111: alu_output = input0 + input1; // add, lw, sw, 
            3'b001: alu_output = input0 - input1;// sub
            3'b010: alu_output = input1 << input0; // sll
            3'b011: alu_output = input0 & input1; // and
        endcase
    end
endmodule