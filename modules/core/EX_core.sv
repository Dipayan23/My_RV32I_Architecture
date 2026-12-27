module EX_core (
    input logic [31:0] EX_current_PC,
    input logic [6:0]  EX_opcode,
    input logic [2:0]  EX_funct3,
    input logic [6:0]  EX_funct7,
    input logic [31:0] EX_immediate,

    // Control Signals
    input logic       EX_Branch,
    input logic [1:0] EX_ALUSrcA,
    input logic [1:0] EX_ALUSrcB,

    // Forward unit
    input logic FU_readA,
    input logic FU_readB,
    input logic [31:0] FU_resultA,
    input logic [31:0] FU_resultB,

    // Register File Data
    input logic [31:0] EX_read_data1,
    input logic [31:0] EX_read_data2,
    input logic        EX_Branch_EST,

    // Output
    output logic        EX_Branch_mispredict,
    output logic EX_Branch_taken,
    output logic [31:0] EX_Branch_actual_target,
    output logic [3:0]  EX_alu_op,
    output logic [31:0] EX_alu_result,
    output logic [31:0] EX_Jump_target
);

logic EX_ALUzero;


branch_logic branch_logic_inst (
    .PC(EX_current_PC),
    .Branch(EX_Branch),
    .Branch_EST(EX_Branch_EST),
    .EX_Immediate(EX_immediate),
    .funct3(EX_funct3),
    .ALUzero(EX_ALUzero),
    .Branch_mispredict(EX_Branch_mispredict),
    .Branch_taken(EX_Branch_taken),
    .Branch_actual_target(EX_Branch_actual_target)
);

alu_control alu_control_inst(
    .opcode(EX_opcode),
    .funct3(EX_funct3),
    .funct7(EX_funct7),
    .alu_op(EX_alu_op)
);

logic [31:0] ALUsrcA_mux_input [3:0];
assign ALUsrcA_mux_input[0] = EX_read_data1;
assign ALUsrcA_mux_input[1] = EX_current_PC;
assign ALUsrcA_mux_input[2] = 32'b0;
logic [31:0] EX_srcA_temp;

mux #(
   .DATA_WIDTH(32),
   .NUM_INPUT(4) 
) ALUsrcA_mux_inst (
    .data_in(ALUsrcA_mux_input),
    .sel(EX_ALUSrcA),
    .data_out(EX_srcA_temp)
);

logic [31:0] ALUsrcB_mux_input [3:0];
assign ALUsrcB_mux_input[0] = EX_read_data2;
assign ALUsrcB_mux_input[1] = EX_immediate;
assign ALUsrcB_mux_input[2] = 32'd4;
logic [31:0] EX_srcB_temp;

mux #(
   .DATA_WIDTH(32),
   .NUM_INPUT(4) 
) ALUsrcB_mux_inst (
    .data_in(ALUsrcB_mux_input),
    .sel(EX_ALUSrcB),
    .data_out(EX_srcB_temp)
);

logic [31:0] EX_srcA;
logic [31:0] EX_srcB;
logic [31:0] forward_unit_muxA_input [1:0];
logic [31:0] forward_unit_muxB_input [1:0];

assign forward_unit_muxA_input[0] = EX_srcA_temp;
assign forward_unit_muxA_input[1] = FU_resultA;

assign forward_unit_muxB_input[0] = EX_srcB_temp;
assign forward_unit_muxB_input[1] = FU_resultB

mux #(
    .DATA_WIDTH(32),
    .NUM_INPUT(2)
) forward_unit_muxA_inst(
    .data_in(forward_unit_muxA_input),
    .sel(FU_readA),
    .data_out(EX_srcA)
);

mux #(
    .DATA_WIDTH(32),
    .NUM_INPUT(2)
) forward_unit_muxB_inst (
    .data_in(forward_unit_muxB_input),
    .sel(FU_readB),
    .data_out(EX_srcB)
);

alu_core alu_core_inst (
    .a(EX_srcA),
    .b(EX_srcB),
    .alu_control(EX_alu_op),
    .result(EX_alu_result),
    .zero(EX_ALUzero)
);

Jump_logic Jump_logic_inst (
    .EX_current_PC(EX_current_PC),
    .EX_opcode(EX_opcode),
    .EX_read_data1(EX_read_data1),
    .EX_immediate(EX_immediate),
    .EX_Jump_target(EX_Jump_target)
);

    
endmodule