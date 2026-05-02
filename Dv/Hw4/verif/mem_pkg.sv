package mem_pkg;

  class Transaction;

    rand logic [15:0] address;
    rand logic [7:0]  data_in;
         logic [8:0]  data_out;
         logic [8:0]  expected_data;

    static int error = 0;

    function new();
      address = $urandom_range(0, 65535);
      data_in  = $urandom_range(0, 255);
      expected_data = {^data_in, data_in}; 	// even parity
    endfunction

    function void print_data_out();
      $display("[%0t] data_out = %0h", $time, data_out);
    endfunction

    static function void print_error();
      $display("[%0t] Total Errors = %0d", $time, error);
    endfunction

    function void check_data();
      if (data_out !== expected_data) begin
        error++;
        $display("[%0t] ERROR: expected=%0h actual=%0h",
                 $time, expected_data, data_out);
      end
      else begin
        $display("[%0t] PASS: expected=%0h actual=%0h",
                 $time, expected_data, data_out);
      end
    endfunction

    function Transaction copy();
      Transaction t;
      t = new();
      t.address       = this.address;
      t.data_in       = this.data_in;
      t.data_out      = this.data_out;
      t.expected_data = this.expected_data;
      return t;
    endfunction

  endclass

endpackage