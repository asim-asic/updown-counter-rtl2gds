interface counter_if (
    input logic clk
);
  logic rst_n;
  logic en;
  logic up;
  logic [7:0] count;
  logic wrap;
endinterface
