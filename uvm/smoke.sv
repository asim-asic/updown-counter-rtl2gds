`include "uvm_macros.svh"
import uvm_pkg::*;

module smoke;
  bit clk;
  int val;

  always #5 clk = ~clk;

  a_range :
  assert property (@(posedge clk) val < 10)
  else $error("val out of range");

  initial begin
    repeat (5) begin
      @(negedge clk);
      val = $urandom_range(0, 9);
      `uvm_info("SMOKE", $sformatf("val=%0d", val), UVM_LOW)
    end
    @(negedge clk);
    val = 20;  // should fire the assertion once
    @(negedge clk);
    $finish;
  end
endmodule
