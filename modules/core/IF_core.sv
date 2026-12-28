module IF_core (
    input logic clk,
    input logic rst,
    input logic stall,
    input logic EX_Jump,
    input logic [31:0] EX_Jump_target,
    input logic [31:0] EX_PC,
    input logic Branch_mispredict,
    input logic EX_Branch_taken,
    input logic EX_Branch,
    input logic [31:0] EX_Branch_actual_target,

    output logic [31:0] current_PC,
    output logic [31:0] instruction,
    output logic Branch_EST,
    output logic flush
);

logic [31:0] next_PC;
logic [31:0] Branch_Prediction_Target;


program_counter_core #(
    .address_width(32)
) program_counter_core_inst (
    .clk(clk),
    .rst(rst),
    .stall(stall),
    .next_pc_addr(next_PC),
    .current_pc_addr(current_PC)
);

instruction_memory #(
    .INSTRUCTION_WIDTH(32),
    .DEPTH(1024)
) instruction_memory_inst (
    .PC_address(current_PC),
    .instruction(instruction)
);

branch_predictor #(
    .BHT_ENTRIES(256)
) branch_predictor_inst (
    .clk(clk),
    .rst(rst),
    .IF_PC(current_PC),
    .instruction(instruction),
    .EX_Branch(EX_Branch),
    .EX_PC(EX_PC),
    .EX_Branch_taken(EX_Branch_taken),
    .Branch_EST(Branch_EST),
    .Branch_Target(Branch_Prediction_Target)
);

PC_Controller PC_Controller_inst(
    .current_PC(current_PC),
    .EX_Jump(EX_Jump),
    .EX_Jump_target(EX_Jump_target),
    .Branch_EST(Branch_EST),
    .Branch_Prediction_target(Branch_Prediction_Target),
    .Branch_actual_target(EX_Branch_actual_target),
    .Branch_mispredict(Branch_mispredict),
    .next_PC(next_PC),
    .flush(flush)
);
    
endmodule