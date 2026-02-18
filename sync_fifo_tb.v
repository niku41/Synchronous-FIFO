`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12.02.2026 10:00:41
// Design Name: 
// Module Name: sync_fifo_tb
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


module sync_fifo_tb;

  parameter DEPTH = 8;
  parameter DATA_WIDTH = 8;

  reg clk, rst;
  reg wr_en, rd_en;
  reg [DATA_WIDTH-1:0] data_in;
  wire [DATA_WIDTH-1:0] data_out;
  wire full, empty;

  // Instantiate DUT
  sync_fifo #(DEPTH, DATA_WIDTH) dut (
    .clk(clk),
    .rst(rst),
    .wr_en(wr_en),
    .rd_en(rd_en),
    .data_in(data_in),
    .data_out(data_out),
    .full(full),
    .empty(empty)
  );

  // Clock generation (10ns period)
  always #5 clk = ~clk;

  integer i;

  initial begin
    clk = 0;
    rst = 0;
    wr_en = 0;
    rd_en = 0;
    data_in = 0;

    // Apply reset
    #10;
    rst = 1;
    #10;
    rst = 0;

    // ----------------------
    // WRITE 8 VALUES
    // ----------------------
    for (i = 1; i <= DEPTH; i = i + 1) begin
      @(posedge clk);
      wr_en = 1;
      data_in = i;
    end

    @(posedge clk);
    wr_en = 0;   // stop writing

    // Try writing when full
    @(posedge clk);
    wr_en = 1;
    data_in = 8'hAA;

    @(posedge clk);
    wr_en = 0;

    // ----------------------
    // READ ALL VALUES
    // ----------------------
    for (i = 1; i <= DEPTH; i = i + 1) begin
      @(posedge clk);
      rd_en = 1;
    end

    @(posedge clk);
    rd_en = 0;

    // Try reading when empty
    @(posedge clk);
    rd_en = 1;

    @(posedge clk);
    rd_en = 0;

    #20;
    $finish;
  end

endmodule
