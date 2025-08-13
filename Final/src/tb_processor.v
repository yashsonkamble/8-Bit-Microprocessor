`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 30.03.2024 20:48:49
// Design Name: 
// Module Name: tb_processor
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

module tb_processor;

    reg clock;
    wire [7:0] read_data1;
    wire [7:0] read_data2;

    processor uut (
        .clock(clock),
        .read_data1_out(read_data1),
        .read_data2_out(read_data2)
    );

    initial begin
        clock = 1;
        forever #20 clock = ~clock;
    end

    initial begin
        #440;
        $finish;
    end

endmodule
