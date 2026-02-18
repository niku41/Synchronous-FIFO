`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12.02.2026 09:43:38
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


module sync_fifo #(parameter DEPTH=8, DATA_WIDTH=8)(
    input clk, rst,
    input wr_en, rd_en,
    input [DATA_WIDTH-1:0] data_in,
    output reg [DATA_WIDTH-1:0] data_out,
    output full, empty
);

localparam ADDR_SIZE = $clog2(DEPTH);

reg [ADDR_SIZE:0] wptr, rptr;  // EXTRA BIT
reg [DATA_WIDTH-1:0] fifo_mem [0:DEPTH-1];

// WRITE
always @(posedge clk) begin
    if (rst)
        wptr <= 0;
    else if (wr_en && !full) begin
        fifo_mem[wptr[ADDR_SIZE-1:0]] <= data_in;
        wptr <= wptr + 1;
    end
end

// READ
always @(posedge clk) begin
    if (rst)
        rptr <= 0;
    else if (rd_en && !empty) begin
        data_out <= fifo_mem[rptr[ADDR_SIZE-1:0]];
        rptr <= rptr + 1;
    end
end

assign full  = (wptr[ADDR_SIZE] != rptr[ADDR_SIZE]) &&
               (wptr[ADDR_SIZE-1:0] == rptr[ADDR_SIZE-1:0]);

assign empty = (wptr == rptr);

endmodule
