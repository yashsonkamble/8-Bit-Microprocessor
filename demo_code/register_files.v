`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 21.03.2024 20:49:13
// Design Name: 
// Module Name: register_files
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

module register_files(
input wire clock,
input wire reset,
input wire [1:0] reg_read1,
input wire [1:0] reg_read2,
input wire [7:0] write_data,
input wire reg_write,
output reg [7:0] read_data1,
output reg [7:0] read_data2
    );
    reg [7:0] registers[0:3];
    always @(*) begin
        read_data1 <= registers[reg_read1];
        read_data2 <= registers[reg_read2];
    end
    
    always @(posedge clock or posedge reset) begin
        if (reset) begin
            registers[0] <= 8'b00001000;
            registers[1] <= 8'b00000001;
            registers[2] <= 8'b00001001;
            registers[3] <= 8'b00000011;
        end
        else if (reg_write == 1'b1) begin
            registers[reg_read2] <= write_data;
        end
    end 
endmodule