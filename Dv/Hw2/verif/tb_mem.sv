module tb_mem;

    logic clk;
    logic read, write;
    logic [15:0] addr;
    logic [7:0] data_in;
    logic [7:0] data_out;

    int error_count = 0;

    ram_model uut (
        .clk(clk),
        .read(read),
        .write(write),
        .addr(addr),
        .data_in(data_in),
        .data_out(data_out)
    );

    initial begin

     $fsdbDumpfile("waves.fsdb");

     $fsdbDumpvars(0, tb_mem);

    end
    initial clk = 0;
    always #5 clk = ~clk;

  
    bit [15:0] address_array[];
    bit [7:0]  data_to_write_array[];
    bit [7:0]  data_read_expect_assoc [bit[15:0]];
    bit [7:0]  data_read_queue[$];

    initial begin
        address_array = new[6];
        data_to_write_array = new[6];

        foreach(address_array[i]) begin
            address_array[i] = $urandom_range(0, 65535);
            data_to_write_array[i] = $urandom_range(0, 255);

            data_read_expect_assoc[address_array[i]] = data_to_write_array[i];
        end

        $display("WRITE PHASE");

        foreach(address_array[i]) begin
            @(posedge clk);
            write = 1;
            read  = 0;
            addr  = address_array[i];
            data_in = data_to_write_array[i];

            $display("WRITE: Addr=%0d Data=%0h", addr, data_in);
        end

        @(posedge clk);
        write = 0;

        $display("READ PHASE");

        for (int i = 5; i >= 0; i--) begin
            @(posedge clk);
            read  = 1;
            write = 0;
            addr  = address_array[i];

            @(posedge clk); 

            data_read_queue.push_back(data_out);

            $display("READ: Addr=%0d Data=%0h", addr, data_out);

            if (data_out !== data_read_expect_assoc[addr]) begin
                $display("ERROR at Addr=%0d Expected=%0h Got=%0h",
                         addr,
                         data_read_expect_assoc[addr],
                         data_out);
                error_count++;
            end
        end

        @(posedge clk);
        read = 0;

        $display("DATA READ QUEUE");
        foreach(data_read_queue[i]) begin
            $display("Queue[%0d] = %0h", i, data_read_queue[i]);
        end

        $display("FINAL RESULT");
        $display("Error Count = %0d", error_count);

        if (error_count == 0)
            $display("TEST PASSED");
        else
            $display("TEST FAILED");

        $finish;
    end

endmodule
