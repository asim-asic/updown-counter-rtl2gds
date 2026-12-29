class counter_item extends uvm_sequence_item;
  bit rst_n = 1;
  bit en;
  bit up;
  logic [7:0] count;
  logic wrap;

  `uvm_object_utils(counter_item)

  function new(string name = "counter_item");
    super.new(name);
  endfunction

  // using instead of randomize();
  function void randomize_inputs();
    en = ($urandom_range(0, 9) < 8);  // enabled about 80% of time
    up = $urandom_range(0, 1);
  endfunction

  function string convert2string();
    return $sformatf("rst_n=%b en=%b up=%b count=%0d wrap=%b", rst_n, en, up, count, wrap);
  endfunction
endclass
