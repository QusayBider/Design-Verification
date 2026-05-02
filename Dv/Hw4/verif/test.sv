program test(mem_if.tb_mp mif);

  import mem_pkg::*;

  Transaction gen_q[$];
  Transaction exp_q[$];
  Transaction out_q[$];

  task generate_transactions(int count);
    Transaction tr;

    repeat (count) begin
      tr = new();
      gen_q.push_back(tr.copy());
      exp_q.push_back(tr.copy());
      $display("[%0t] Generated: addr=%0h data_in=%0h expected=%0h",
               $time, tr.address, tr.data_in, tr.expected_data);
    end
  endtask

  task drive_transactions();
  Transaction tr;

  while (gen_q.size() > 0) begin
    tr = gen_q.pop_front();

    mif.cb.address <= tr.address;
    mif.cb.data_in <= tr.data_in;
    mif.cb.write   <= 1;
    mif.cb.read    <= 0;
    @(mif.cb);

    mif.cb.write <= 0;
    mif.cb.read  <= 0;
    @(mif.cb);

    // Read
    mif.cb.address <= tr.address;
    mif.cb.write   <= 0;
    mif.cb.read    <= 1;
    @(mif.cb);

    mif.cb.read <= 0;
    @(mif.cb);
  end
endtask

 task collect_output(int count);
  Transaction tr;

  repeat (count) begin
    // write cycle
    @(mif.cb);

    // idle cycle
    @(mif.cb);

    // read cycle
    @(mif.cb);

    // sample after read
    @(mif.cb);

    tr = new();
    tr.data_out = mif.cb.data_out;
    out_q.push_back(tr);

    $display("[%0t] Collected data_out=%0h", $time, tr.data_out);
  end
endtask

  task checker(int count);
    Transaction expected_tr;
    Transaction actual_tr;

    repeat (count) begin
      wait(out_q.size() > 0);

      expected_tr = exp_q.pop_front();
      actual_tr   = out_q.pop_front();

      expected_tr.data_out = actual_tr.data_out;
      expected_tr.check_data();
    end

    Transaction::print_error();
  endtask

  initial begin
    int num_transactions = 10;

    mif.cb.write   <= 0;
    mif.cb.read    <= 0;
    mif.cb.data_in <= 0;
    mif.cb.address <= 0;

    repeat (2) @(mif.cb);

    generate_transactions(num_transactions);

    fork
      drive_transactions();
      collect_output(num_transactions);
      checker(num_transactions);
    join

    #100;
    $finish;
  end

endprogram