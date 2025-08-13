`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 28.03.2024 22:34:11
// Design Name: 
// Module Name: processor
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


module processor(
input wire clock,
input wire reset,
input wire [7:0] instruction_address,
input wire [7:0] instruction,
 
input wire mem_read,
input wire mem_write,
input wire alu_op,
input wire reg_write,
input wire alu_source,
input wire reg_write_source,
 
 input wire [7:0] read_data1,
 input wire [7:0] read_data2,
 input wire [7:0] output_immediate,
 input wire [7:0] alu_mux_output,
 input wire [2:0] operator, // alu control unit output
 input wire [7:0] alu_output,
 input wire [7:0] dm_read_memory,
 input wire [7:0] dm_write_data
    );
    
 
 program_counter pc(
 .clock(clock),
 .reset(reset),
 .instruction_address(instruction_address)
 );
 
 instruction_memory im(
 .clock(clock),
 .instruction_address(instruction_address),
 .instruction(instruction)
 );
 
 control_unit cu(
// .clock(clock),
 .op_code(instruction[7:6]),
 .mem_read(mem_read),
 .mem_write(mem_write),
 .alu_op(alu_op),
 .reg_write(reg_write),
 .alu_source(alu_source),
 .reg_write_source(reg_write_source)
 );
 
 register_files rf(
 .clock(clock),
 .reg_read1(instruction[3:2]),
 .reg_read2(instruction[5:4]),
 .write_data(dm_write_data),
 .reg_write(reg_write),
 .read_data1(read_data1),
 .read_data2(read_data2)
 );
 
 sign_extension se(
// .clock(clock),
 .input_immediate(instruction[1:0]),
 .output_immediate(output_immediate)
 );
 
 alu_control_unit acu(
// .clock(clock),
 .function_code(instruction[1:0]),
 .alu_op(alu_op),
 .operator(operator)
 );
 
 multiplexer alu_mux(
// .clock(clock),
 .input0(output_immediate),
 .input1(read_data2),
 .signal(alu_source),
 .mux_output(alu_mux_output)
 );

 arithmetic_logic_unit alu(
// .clock(clock),
 .input0(read_data1),
 .input1(alu_mux_output),
 .signal(operator),
 .alu_output(alu_output)
 );
 
 data_memory dm(
 .clock(clock),
 .memory_read(mem_read),
 .memory_write(mem_write),
 .address(alu_output),
 .write_data(read_data2),
 .read_data(dm_read_memory)
 );
 
 multiplexer dm_mux(
// .clock(clock),
 .input0(dm_read_memory),
 .input1(alu_output),
 .signal(reg_write_source),
 .mux_output(dm_write_data)
 );
 
endmodule
