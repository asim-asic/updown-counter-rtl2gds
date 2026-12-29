class counter_test extends uvm_test;
  `uvm_component_utils(counter_test)

  counter_env env;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    env = counter_env::type_id::create("env", this);
  endfunction

  task run_phase(uvm_phase phase);
    counter_directed_seq dseq = counter_directed_seq::type_id::create("dseq");
    counter_random_seq   rseq = counter_random_seq::type_id::create("rseq");
    phase.raise_objection(this);
    dseq.start(env.agt.sqr);
    rseq.start(env.agt.sqr);
    repeat (2) @(negedge env.agt.drv.vif.clk);
    phase.drop_objection(this);
  endtask
endclass
