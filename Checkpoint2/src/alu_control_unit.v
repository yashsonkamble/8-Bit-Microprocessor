`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 14.03.2024 18:42:50
// Design Name: 
// Module Name: alu_control_unit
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


module alu_control_unit(
//input wire clock,
input wire [1:0] function_code,
input wire alu_op,
output reg [2:0] operator
    );
//    always @(posedge clock) begin
    always @(*) begin
        if (alu_op == 1'b1) begin
            case(function_code)
                2'b00: begin
                   operator = 3'b000; // for add 
                end
                2'b01: begin
                    operator = 3'b001; // for subtraction
                end
                2'b10: begin
                    operator = 3'b010; // for sll
                end
                2'b11: begin
                    operator = 3'b011; // for and operation
                end
            endcase
        end
        else begin
            operator = 3'b111; // to denote alu that it does not need to perform any operation
        end
    end
endmodule
