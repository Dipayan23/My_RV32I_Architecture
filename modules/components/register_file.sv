    // This module is the implementation of the register file for the architecture

module register_file #(
    parameter NUMBER_OF_registers = 32,
    parameter DATA_WIDTH = 32
) (
    input logic clk,
    input logic rst,
    input logic regWrite,
    input logic [4:0] read_w1,
    input logic [4:0] read_w2,
    input logic [4:0] write_reg,
    input logic [DATA_WIDTH-1:0] wr_data,
    output logic [DATA_WIDTH-1:0] read_data1,
    output logic [DATA_WIDTH-1:0] read_data2
);

logic [DATA_WIDTH-1:0] registers [0:NUMBER_OF_registers-1];

// Write data to the register file
always_ff @(posedge clk or negedge rst) begin
    if (!rst) begin
        for (int i = 0; i < NUMBER_OF_registers; i++) begin
            registers[i] <= '0;
        end
    end
    else if (regWrite && write_reg != 0) begin
        registers[write_reg] <= wr_data;
    end
end

// Read data from the register file
always_comb begin
    
    read_data1 = registers[read_w1];
    read_data2 = registers[read_w2];

end
// Initialize the register file to zero
initial begin
    for (int i = 0; i < NUMBER_OF_registers; i++) begin
        registers[i] = '0;
    end
end
endmodule