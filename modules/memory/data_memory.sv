
module data_memory #(
    parameter int DATA_WIDTH = 32,
    parameter int ADDR_WIDTH = 32,
    parameter int MEMORY_DEPTH = 1024
) (
    input logic clk,
    input logic rst,

    input logic MemWrite,
    input logic MemRead,

    input logic [ADDR_WIDTH-1:0] addr,
    input logic [DATA_WIDTH-1:0] write_data,

    output logic [DATA_WIDTH-1:0] read_data
);

    logic [DATA_WIDTH-1:0] mem [0:MEMORY_DEPTH-1];

    logic [ADDR_WIDTH-1:0] word_index;

    assign word_index = addr >> 2;

    // Synchronous write
    always_ff @(posedge clk) begin

        if (rst &&
            MemWrite &&
            (addr[1:0] == 2'b00) &&
            (word_index < MEMORY_DEPTH)) begin

            mem[word_index] <= write_data;

        end

    end

    // Asynchronous read
    always_comb begin

        read_data = '0;

        if (MemRead &&
            (addr[1:0] == 2'b00) &&
            (word_index < MEMORY_DEPTH)) begin

            read_data = mem[word_index];

        end

    end

endmodule
