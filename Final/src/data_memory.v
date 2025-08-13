`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 21.03.2024 20:27:17
// Design Name: 
// Module Name: data_memory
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


module data_memory(
input wire clock,
input wire memory_read,
input wire memory_write,
input wire [7:0] address,
input wire [7:0] write_data,
output reg [7:0] read_data
    );
    reg [7:0] data_mem[0:255];
    integer i;
    initial
        begin
//            $readmemb("memory_file.txt", data_mem);
            data_mem[0] = 8'b00000000;
            data_mem[1] = 8'b00000000;
            data_mem[2] = 8'b00000000;
            data_mem[3] = 8'b00001000;
            data_mem[4] = 8'b00000000;
             for (i = 5; i < 256; i = i + 1) begin
                data_mem[i] = 8'b00000000;
             end
        end
    
    always @* begin
        if (memory_read == 1'b1) begin
            read_data <= data_mem[address];
        end
    end
    
    always @(posedge clock) begin
        if (memory_write == 1'b1) begin
            data_mem[address] <= write_data;
        end
    end

//    always @(negedge clock) begin
//        if (memory_read == 1'b1) begin
//            read_data = data_mem[address];
//        end
//        if (memory_write == 1'b1) begin
//            data_mem[address] <= write_data;
//        end
//    end
endmodule

// initial block removed non blocking assignment and always block