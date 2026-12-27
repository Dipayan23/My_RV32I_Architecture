// Module for Instruction memory architecture

module instruction_memory #(
    parameter INSTRUCTION_WIDTH = 32,
    parameter int DEPTH = 1024
) (
    input logic [31:0] PC_address,
    output logic [INSTRUCTION_WIDTH-1:0] instruction
);

logic [INSTRUCTION_WIDTH-1:0] memory [0:DEPTH-1];

initial begin
    $readmemh("instruction_memory.hex",memory);
end

always_comb begin
    instruction = 32'b0;
    if (PC_address<DEPTH*4 && PC_address[1:0] == 2'b00) begin
        instruction = memory[PC_address[31:2]];
    end
end
    
endmodule