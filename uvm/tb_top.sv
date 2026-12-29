`include "uvm_macros.svh"
import uvm_pkg::*;

`include "counter_item.sv"
`include "counter_seq.sv"
`include "counter_driver.sv"
`include "counter_monitor.sv"
`include "counter_agent.sv"
`include "counter_scoreboard.sv"
`include "counter_coverage.sv"
`include "counter_env.sv"
`include "counter_test.sv"

module tb_top;
  bit clk;
  always #5 clk = ~clk;

  counter_if vif (clk);

  counter dut (
      .clk(clk),
      .rst_n(vif.rst_n),
      .en(vif.en),
      .up(vif.up),
      .count(vif.count),
      .wrap(vif.wrap)
  );

  a_reset :
  assert property (@(negedge clk) !vif.rst_n |-> vif.count == 0 && !vif.wrap);

  a_hold :
  assert property (@(posedge clk) disable iff (!vif.rst_n) !vif.en |=> $stable(
      vif.count
  ) && !vif.wrap);

  a_wrap_up :
  assert property (@(posedge clk) disable iff (!vif.rst_n)
    vif.en && vif.up && vif.count == 255 |=> vif.count == 0 && vif.wrap);

  a_wrap_down :
  assert property (@(posedge clk) disable iff (!vif.rst_n)
    vif.en && !vif.up && vif.count == 0 |=> vif.count == 255 && vif.wrap);

  initial begin
    vif.rst_n = 0;
    vif.en    = 0;
    vif.up    = 0;
    uvm_config_db#(virtual counter_if)::set(null, "*", "vif", vif);
    run_test("counter_test");
  end

  // count and wrap must clear before the next clock edge
  always @(negedge vif.rst_n) begin
    if ($time > 0) begin
      #1;
      a_async_reset :
      assert (vif.count == 0 && !vif.wrap)
      else $error("reset is not asynchronous");
    end
  end
endmodule
