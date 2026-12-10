`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 14.07.2026 12:49:51
// Design Name: 
// Module Name: sync_fifo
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



module sync_fifo #(
    parameter data_width = 8,
    parameter depth = 16)
    
   (input logic clk,
    input logic reset_n,
    input logic write_enable,
    input logic read_enable,
    input logic [data_width-1:0] data_in,
    output logic [data_width-1:0] data_out,
    output logic empty,
    output logic full);

    localparam PTR_WIDTH = (depth > 1) ? $clog2(depth) : 1;
    localparam COUNT_WIDTH = $clog2(depth + 1);
    logic [data_width-1:0] memory [0:depth-1];
    logic [PTR_WIDTH-1:0] write_ptr;
    logic [PTR_WIDTH-1:0] read_ptr;
    logic [COUNT_WIDTH-1:0] count;
    logic do_write;
    logic do_read;

    assign full  = (count == depth);
    assign empty = (count == 0);
    assign do_write = write_enable && !full;
    assign do_read  = read_enable && !empty;

    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            write_ptr <= 0;
            read_ptr  <= 0;
            count     <= 0;
            data_out  <= 0;
        end
        else begin
            if (do_write) begin
                if (write_ptr == depth - 1)
                    write_ptr <= 0;
                else
                    write_ptr <= write_ptr + 1;
            end
            if (do_read) begin
                data_out <= memory[read_ptr];
                if (read_ptr == depth - 1)
                    read_ptr <= 0;
                else
                    read_ptr <= read_ptr + 1;
            end

            case ({do_write, do_read})
                2'b10: count <= count + 1;
                2'b01: count <= count - 1;
                2'b11: count <= count;
                2'b00: count <= count;
            endcase
        end
    end

    always_ff @(posedge clk) begin
        if (reset_n && do_write) begin
            memory[write_ptr] <= data_in;
        end
    end
endmodule