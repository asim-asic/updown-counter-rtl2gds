`timescale 1ns / 1ps

// Gate-level testbench: inputs change on negedge, outputs checked on negedge
module tb_gls;
  reg clk = 0, rst_n = 0, en = 0, up = 1;
  wire [7:0] count;
  wire wrap;
  reg [7:0] exp_count = 0;
  reg exp_wrap = 0;
  integer checks = 0, errors = 0;

  counter dut (.clk(clk), .rst_n(rst_n), .en(en), .up(up), .count(count), .wrap(wrap));

  always #10 clk = ~clk;

  // expected behaviour
  always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      exp_count <= 0;
      exp_wrap  <= 0;
    end else begin
      exp_wrap <= en && (up ? exp_count == 8'd255 : exp_count == 8'd0);
      if (en) exp_count <= up ? exp_count + 8'd1 : exp_count - 8'd1;
    end
  end

  always @(negedge clk) begin
    checks = checks + 1;
    if (count !== exp_count || wrap !== exp_wrap) begin
      errors = errors + 1;
      $display("ERROR t=%0t count=%0d exp=%0d wrap=%b exp=%b", $time, count, exp_count, wrap, exp_wrap);
    end
  end

  initial begin
    $dumpfile("gls.vcd");
    $dumpvars(0, tb_gls);
    repeat (3) @(negedge clk);
    rst_n = 1; en = 1;
    repeat (260) @(negedge clk);        // wrap up
    up = 0;
    repeat (20) @(negedge clk);         // wrap down
    en = 0;
    repeat (5) @(negedge clk);          // hold
    en = 1; up = 1;
    repeat (10) @(negedge clk);
    #3 rst_n = 0;                       // async reset
    #3;
    if (count !== 0 || wrap !== 0) begin
      errors = errors + 1;
      $display("ERROR: async reset did not clear outputs");
    end
    @(negedge clk) rst_n = 1;
    repeat (5) @(negedge clk);
    $display("GLS checks=%0d errors=%0d %s", checks, errors, errors == 0 ? "PASS" : "FAIL");
    $finish;
  end
endmodule
