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
input wire [1:0] reg_read1,
input wire [1:0] reg_read2,
input wire [7:0] write_data,
input wire reg_write,
output reg [7:0] read_data1,
output reg [7:0] read_data2
    );
    reg [7:0] registers[0:3];
    initial begin
//            registers[0] <= 8'b00_00_00_11;
//            registers[1] <= 8'b11_11_10_01;
//            registers[2] <= 8'b00_00_01_01;
//            registers[3] <= 8'b00_00_11_11;
//        $readmemb("register_values.txt", registers);
            registers[0] = 8'b00000000;
            registers[1] = 8'b00000001;
            registers[2] = 8'b00000010;
            registers[3] = 8'b00000011;
    end
    
    always @* begin
        read_data1 <= registers[reg_read1];
        read_data2 <= registers[reg_read2];
    end
    
    always @(posedge clock) begin
        if (reg_write == 1'b1) begin
            registers[reg_read2] <= write_data;
        end
    end
    
//    always @(posedge clock) begin
//        read_data1 = registers[reg_read1];
//        read_data2 = registers[reg_read2];
//    end
    
//    always @(negedge clock) begin
//        if (reg_write == 1'b1) begin
//            registers[reg_read2] <= write_data;
//        end
//    end
    
endmodule

// initial block removed non blocking assignment and always block
