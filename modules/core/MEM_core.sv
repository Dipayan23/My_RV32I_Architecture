module MEM_core (
    input clk,
    input rst,

    input logic [31:0] MEM_alu_result,
    input logic MEM_MemWrite,
    input logic MEM_MemRead,
    input logic [31:0] MEM_read_dataB,

    output logic [31:0] MEM_memory_read_data
);

data_memory data_memory_inst(
    .clk(clk),
    .rst(rst),
    .MemWrite(MEM_MemWrite),
    .MemRead(MEM_MemRead),
    .addr(MEM_alu_result),
    .write_data(MEM_read_dataB),
    .read_data(MEM_memory_read_data)
);
    
endmodule