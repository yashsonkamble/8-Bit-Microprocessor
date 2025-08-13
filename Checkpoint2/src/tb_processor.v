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

module processor_tb;

    reg clock;
    reg reset;
    
     wire [7:0] instruction_address;
     wire [7:0] instruction;
     
     wire mem_read;
     wire mem_write;
     wire alu_op;
     wire reg_write;
     wire alu_source;
     wire reg_write_source;
     
     wire [7:0] read_data1;
     wire [7:0] read_data2;
     wire [7:0] output_immediate;
     wire [7:0] alu_mux_output;
     wire [2:0] operator; // alu control unit output
     wire [7:0] alu_output;
     wire [7:0] dm_read_memory;
     
     wire [7:0] dm_write_data;

    processor uut (
        .clock(clock), 
        .reset(reset),
        .instruction_address(instruction_address),
        .instruction(instruction),
        .mem_read(mem_read),
        .mem_write(mem_write),
        .alu_op(alu_op),
        .reg_write(reg_write),
        .alu_source(alu_source),
        .reg_write_source(reg_write_source),
        .read_data1(read_data1),
        .read_data2(read_data2),
        .output_immediate(output_immediate),
        .alu_mux_output(alu_mux_output),
        .operator(operator),
        .alu_output(alu_output),
        .dm_read_memory(dm_read_memory),
        .dm_write_data(dm_write_data)
    );

    initial begin
        clock = 1;
        forever #20 clock = ~clock;
    end

    initial begin
        reset = 1;
        #20;
        reset = 0;

        #440;
        $finish;
    end

endmodule
