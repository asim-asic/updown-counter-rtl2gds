class counter_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(counter_scoreboard)

  uvm_analysis_imp #(counter_item, counter_scoreboard)       imp;

  bit                                                  [7:0] exp_count;
  bit                                                        exp_wrap;
  int                                                        checks,    errors;

  function new(string name, uvm_component parent);
    super.new(name, parent);
    imp = new("imp", this);
  endfunction

  // called each time the monitor sends a sample
  function void write(counter_item t);
    // reference model, following the spec
    exp_wrap = 0;
    if (!t.rst_n) begin
      exp_count = 0;
    end else if (t.en) begin
      if (t.up) begin
        exp_wrap  = (exp_count == 255);
        exp_count = exp_count + 1;
      end else begin
        exp_wrap  = (exp_count == 0);
        exp_count = exp_count - 1;
      end
    end

    checks++;
    if (t.count !== exp_count || t.wrap !== exp_wrap) begin
      errors++;
      `uvm_error("SCB", $sformatf("got %s, expected count=%0d wrap=%b", t.convert2string(),
                                  exp_count, exp_wrap))
    end
  endfunction

  function void report_phase(uvm_phase phase);
    `uvm_info("SCB", $sformatf("checks=%0d errors=%0d", checks, errors), UVM_NONE)
  endfunction
endclass
