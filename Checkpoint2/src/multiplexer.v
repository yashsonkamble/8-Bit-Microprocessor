`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 28.03.2024 21:38:07
// Design Name: 
// Module Name: multiplexer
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


module multiplexer(
//input wire clock,
input wire [7:0] input0,
input wire [7:0] input1,
input wire signal,
output reg [7:0] mux_output
    );
    always @(input0, input1, signal) begin
//    always @(posedge clock) begin
        if (signal == 0) begin
            mux_output = input0;
        end
        else begin
            mux_output = input1;
        end
    end
endmodule
