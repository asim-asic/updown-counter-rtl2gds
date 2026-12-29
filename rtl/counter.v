module counter (
    input clk,
    input rst_n,
    input en,
    input up,
    output reg [7:0] count,
    output reg wrap
);

  always @(posedge clk, negedge rst_n) begin
    if (!rst_n) begin
      count <= 8'd0;
      wrap  <= 1'b0;
    end else begin
      wrap <= 1'b0;
      if (en) begin
        if (up) begin
          count <= count + 8'd1;
          if (count == 8'd255) wrap <= 1'b1;
        end else begin
          count <= count - 8'd1;
          if (count == 8'd0) wrap <= 1'b1;
        end
      end
    end
  end
endmodule
