class counter_monitor extends uvm_monitor;
  `uvm_component_utils(counter_monitor)

  virtual counter_if vif;
  uvm_analysis_port #(counter_item) ap;

  function new(string name, uvm_component parent);
    super.new(name, parent);
    ap = new("ap", this);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if (!uvm_config_db#(virtual counter_if)::get(this, "", "vif", vif))
      `uvm_fatal("MON", "virtual interface not set")
  endfunction

  task run_phase(uvm_phase phase);
    counter_item item;
    forever begin
      @(negedge vif.clk);
      item = counter_item::type_id::create("item");
      item.rst_n = vif.rst_n;
      item.en    = vif.en;
      item.up    = vif.up;
      item.count = vif.count;
      item.wrap  = vif.wrap;
      ap.write(item);
    end
  endtask
endclass
