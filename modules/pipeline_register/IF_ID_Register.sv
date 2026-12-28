module IF_ID_Register #(
    parameter INSTRUCTION_WIDTH = 32,
    parameter ADDRESS_WIDTH = 32
) (
    input logic clk,
    input logic rst,
    input logic flush,
    input logic stall,

    input logic [ADDRESS_WIDTH-1:0] IF_current_pc_addr,
    input logic [INSTRUCTION_WIDTH-1:0] IF_instruction,
    input logic IF_Branch_EST,

    output logic ID_Branch_EST,
    output logic [ADDRESS_WIDTH-1:0] ID_current_pc_addr,
    output logic [INSTRUCTION_WIDTH-1:0] ID_instruction
);

always_ff @( posedge clk or negedge rst) begin
    if (!rst or flush) begin
        ID_current_pc_addr<='0;
        ID_instruction<='0;
        ID_Branch_EST<='0;
    end
    else if(!stall) begin
        ID_Branch_EST<=IF_Branch_EST;
        ID_current_pc_addr <= IF_current_pc_addr;
        ID_instruction <= IF_instruction;
    end
end
    
endmodule