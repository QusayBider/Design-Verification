interface mem_if(input logic clk);

  logic write;
  logic read;
  logic [7:0]  data_in;
  logic [15:0] address;
  logic [8:0]  data_out;

  always @(posedge clk) begin
  assert (!(read === 1'b1 && write === 1'b1))
    else $error("[%0t] ERROR: read and write cannot be high together", $time);
    end

  clocking cb @(posedge clk);
    output write;
    output read;
    output data_in;
    output address;
    input  data_out;
  endclocking

  modport dut_mp (
    input  clk,
    input  write,
    input  read,
    input  data_in,
    input  address,
    output data_out
  );

  modport tb_mp (
    clocking cb,
    input clk
  );

endinterface