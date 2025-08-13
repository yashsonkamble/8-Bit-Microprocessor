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
    reg [7:0] registers [0:3];
    initial begin
        $readmemb("register_values.txt", registers);
    end
    
    always @* begin
        read_data1 = registers[reg_read1];
        read_data2 = registers[reg_read2];
    end
    
    always @(posedge clock) begin
        if (reg_write == 1'b1) begin
            registers[reg_read2] <= write_data;
        end
    end
    
//    always @(posedge clock) begin
//        read_data1 = registers[reg_read1];
//        read_data2 = registers[reg_read2];
//        if (reg_write == 1'b1) begin
//            registers[reg_read2] <= write_data;
//        end
//    end
    
//    always @(reg_read1) begin
//        read_data1 = registers[reg_read1];
//    end
    
//    always @(reg_read2) begin
//        read_data2 = registers[reg_read2];
//    end
    
//    always @(write_data) begin
//        if (reg_write == 1'b1) begin
//            registers[reg_read2] = write_data;
//        end
//    end
    
endmodule
