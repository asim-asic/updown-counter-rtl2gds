class counter_coverage extends uvm_subscriber #(counter_item);
  `uvm_component_utils(counter_coverage)

  int wrap_up, wrap_down, hold, dir_change, mid_reset;
  counter_item prev;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void write(counter_item t);
    if (t.wrap === 1 && t.up) wrap_up++;
    if (t.wrap === 1 && !t.up) wrap_down++;
    if (t.rst_n && !t.en) hold++;
    if (prev != null) begin
      if (t.en && prev.en && t.up != prev.up) dir_change++;
      if (!t.rst_n && prev.rst_n && prev.count != 0) mid_reset++;
    end
    prev = t;
  endfunction

  function void report_phase(uvm_phase phase);
    `uvm_info("COV", $sformatf(
              "wrap_up=%0d wrap_down=%0d hold=%0d dir_change=%0d mid_reset=%0d",
              wrap_up,
              wrap_down,
              hold,
              dir_change,
              mid_reset
              ), UVM_NONE)
  endfunction
endclass
