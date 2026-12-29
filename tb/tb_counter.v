`timescale 1ns / 1ps

module tb_counter ();

  reg clk;
  reg rst_n;
  reg en;
  reg up;
  wire [7:0] count;
  wire wrap;

  counter dut (
      .clk(clk),
      .rst_n(rst_n),
      .en(en),
      .up(up),
      .count(count),
      .wrap(wrap)
  );

  // Clock generation
  initial begin
    clk = 1'b0;
    forever #5 clk = ~clk;
  end

  // Test stimulus
  initial begin

    // Initial value
    rst_n = 1'b0;
    en = 1'b0;
    up = 1'b1;

    // Test 1: Reset
    #12;
    rst_n = 1'b1;

    // Test 2: Count UP
    en = 1'b1;
    up = 1'b1;
    repeat (90) @(posedge clk);

    // Test 3: Count DOWN
    up = 1'b0;
    repeat (60) @(posedge clk);

    // Test 4: Disable counter
    en = 1'b0;
    repeat (2) @(posedge clk);

    // Test 5: Overflow, count up past 255
    en = 1'b1;
    up = 1'b1;
    repeat (270) @(posedge clk);

    // Test 6: Underflow, count down past 0
    up = 1'b0;
    repeat (270) @(posedge clk);

    $finish;
  end

  initial begin
    $dumpfile("counter.vcd");
    $dumpvars(0, tb_counter);
  end
endmodule
