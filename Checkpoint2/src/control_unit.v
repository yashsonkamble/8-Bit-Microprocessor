`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 14.03.2024 18:03:39
// Design Name: 
// Module Name: control_unit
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


module control_unit(
//input wire clock,
input wire [1:0] op_code,
output reg mem_read,
output reg mem_write,
output reg alu_op,
output reg reg_write,
output reg alu_source, // 1 if rd is used for alu
output reg reg_write_source // if alu operation is to be stored then 1
);
    always @(*) begin
//    always @(posedge clock) begin
        case(op_code)
            2'b00: begin // for instructions with function codes
                mem_read = 1'b0;
                mem_write = 1'b0;
                alu_op = 1'b1;
                reg_write = 1'b1;
                alu_source = 1'b1;
                reg_write_source = 1'b1;
            end
            2'b11: begin // addi
                mem_read = 1'b0;
                mem_write = 1'b0;
                alu_op = 1'b0;
                reg_write = 1'b1;
                alu_source = 1'b0;
                reg_write_source = 1'b1;
            end
            2'b01: begin // lw
                mem_read = 1'b1;
                mem_write = 1'b0;
                alu_op = 1'b0;
                reg_write = 1'b1;
                alu_source = 1'b0;
                reg_write_source = 1'b0;
            end
            2'b10: begin // sw
                mem_read = 1'b0;
                mem_write = 1'b1;
                alu_op = 1'b0;
                reg_write = 1'b0;
                alu_source = 1'b0;
                reg_write_source = 1'b0;
            end
        endcase
    end
endmodule
