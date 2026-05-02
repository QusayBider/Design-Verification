module adder_tb;
    localparam WIDTH = 8;
    localparam NUM_TESTS = 100;

    logic clk;
    logic reset;
    logic [WIDTH-1:0] in1, in2;
    logic [WIDTH:0] sum;

    logic [WIDTH-1:0] in_q1 [$];
    logic [WIDTH-1:0] in_q2 [$];
    logic [WIDTH:0]   expected_q [$];
    logic [WIDTH:0]   out_q [$];

    adder #(.WIDTH(WIDTH)) dut (
        .clk(clk),
        .reset(reset),
        .in1(in1),
        .in2(in2),
        .sum(sum)
    );

    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        $fsdbDumpfile("waves.fsdb");
        $fsdbDumpvars(0, adder_tb);
    end

    initial begin
        reset = 1;
        in1   = 0;
        in2   = 0;

        repeat(2) @(posedge clk);
        @(negedge clk);  
        reset = 0;

        begin
            logic [WIDTH-1:0] r1, r2;
            for (int i = 0; i < NUM_TESTS; i++) begin
                r1 = $urandom_range(0, 255);
                r2 = $urandom_range(0, 255);
                in_q1.push_back(r1);
                in_q2.push_back(r2);
                expected_q.push_back(r1 + r2);
            end
        end

        fork
            driver();
            monitor();
            checker();
        join
    end


    task driver();
        while (in_q1.size() > 0) begin
            @(negedge clk);         
            in1 = in_q1.pop_front();
            in2 = in_q2.pop_front();
        end
    endtask

    task monitor();

        repeat(5) @(posedge clk);  
        for (int i = 0; i < NUM_TESTS; i++) begin
            @(posedge clk);
            #1;                      
            out_q.push_back(sum);
        end
    endtask

    task checker();
        int errors;
        logic [WIDTH:0] exp_val, got_val;
        errors = 0;

        wait(out_q.size() == NUM_TESTS);

        for (int i = 0; i < NUM_TESTS; i++) begin
            exp_val = expected_q.pop_front();
            got_val = out_q.pop_front();
            if (exp_val !== got_val) begin
                $display("ERROR [%0d]: expected=%0d  got=%0d", i, exp_val, got_val);
                errors++;
            end
        end

        if (errors == 0)
            $display("TEST PASSED: All %0d tests correct.", NUM_TESTS);
        else
            $display("TEST FAILED: %0d / %0d errors.", errors, NUM_TESTS);

        $finish;
    endtask

endmodule