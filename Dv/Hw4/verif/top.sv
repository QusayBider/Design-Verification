
module top;

  logic clk;

  initial begin
    clk = 0;
    forever #50 clk = ~clk;
  end

   initial begin
        $fsdbDumpfile("waves.fsdb");
        $fsdbDumpvars(0, top);
    end

  mem_if mif(clk);

  my_mem dut(mif);

  test tb(mif);

endmodule