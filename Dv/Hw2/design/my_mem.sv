module ram_model (
    input  logic        clk,
    input  logic        read,
    input  logic        write,
    input  logic [15:0] addr,
    input  logic [7:0]  data_in,
    output logic [7:0]  data_out
);

    logic [8:0] memory [0:65535];

    logic parity;

    always_ff @(posedge clk) begin
        if (write) begin
            parity = ^data_in;
            memory[addr] <= {parity, data_in};
        end

        if (read) begin
            data_out <= memory[addr][7:0]; 
        end
    end

endmodule

