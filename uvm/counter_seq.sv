class counter_base_seq extends uvm_sequence #(counter_item);
  `uvm_object_utils(counter_base_seq)

  function new(string name = "counter_base_seq");
    super.new(name);
  endfunction

  // send the same inputs for n clock cycles
  task send(bit rst_n, bit en, bit up, int n = 1);
    repeat (n) begin
      req = counter_item::type_id::create("req");
      start_item(req);
      req.rst_n = rst_n;
      req.en    = en;
      req.up    = up;
      finish_item(req);
    end
  endtask
endclass

class counter_directed_seq extends counter_base_seq;
  `uvm_object_utils(counter_directed_seq)

  function new(string name = "counter_directed_seq");
    super.new(name);
  endfunction

  task body();
    send(0, 0, 1, 3);  // reset
    send(1, 1, 1, 260);  // up, wraps 255 -> 0
    send(1, 1, 0, 10);  // down, wraps 0 -> 255
    send(1, 0, 0, 5);  // hold
    send(1, 1, 1, 5);  // direction change
    send(0, 1, 1, 2);  // reset while counting
    send(1, 1, 1, 5);
  endtask
endclass

class counter_random_seq extends counter_base_seq;
  `uvm_object_utils(counter_random_seq)

  function new(string name = "counter_random_seq");
    super.new(name);
  endfunction

  task body();
    repeat (500) begin
      req = counter_item::type_id::create("req");
      start_item(req);
      req.randomize_inputs();
      finish_item(req);
    end
  endtask
endclass
