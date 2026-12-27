module ID_core (
    input logic clk,
    input logic rst,

    input logic [31:0] ID_instruction,
    input logic WB_regWrite,
    input logic [4:0] WB_rd,
    input logic [31:0] WB_write_data,

    output logic [31:0] ID_read_data1,
    output logic [31:0] ID_read_data2,
    output logic [4:0] ID_rd,

    output logic [6:0] ID_opcode,
    output logic [2:0] ID_funct3,
    output logic [6:0] ID_funct7,
    output logic [31:0] ID_immediate,

    output logic [4:0] ID_rs1,
    output logic [4:0] ID_rs2,

    output logic       ID_Jump,
    output logic       ID_Branch,
    output logic [1:0] ID_ALUSrcA,
    output logic [1:0] ID_ALUSrcB,
    output logic       ID_MemRead,
    output logic       ID_MemWrite,
    output logic [1:0] ID_RegWDsrc,
    output logic       ID_RegWrite

);

logic [2:0] ID_instruction_type;

logic [1:0] ID_ALUSrcA;
logic [1:0] ID_ALUSrcB;

logic       ID_MemRead;
logic       ID_MemWrite;

logic [1:0] ID_RegWDsrc;
logic       ID_RegWrite;

control_unit control_unit_inst(
    .opcode(ID_opcode),
    .Jump(ID_Jump),
    .Branch(ID_Branch),
    .ALUSrcA(ID_ALUSrcA),
    .ALUSrcB(ID_ALUSrcB),
    .MemRead(ID_MemRead),
    .MemWrite(ID_MemWrite),
    .RegWDsrc(ID_RegWDsrc),
    .RegWrite(ID_RegWrite)
);

instruction_decoder instruction_decoder_inst(
    .instruction(ID_instruction),
    .instruction_type(ID_instruction_type),
    .rs1(ID_rs1),
    .rs2(ID_rs2),
    .rd(ID_rd),
    .opcode(ID_opcode),
    .funct3(ID_funct3),
    .funct7(ID_funct7)
);

immediate_generator immediate_generator_inst(
    .instruction_type(ID_instruction_type),
    .instruction(ID_instruction),
    .immediate(ID_immediate)
);

register_file register_file_inst(
    .clk(clk),
    .rst(rst),
    .regWrite(WB_regWrite),
    .read_w1(ID_rs1),
    .read_w2(ID_rs2),
    .write_reg(WB_rd),
    .wr_data(WB_write_data),
    .read_data1(ID_read_data1),
    .read_data2(ID_read_data2)
);
    
endmodule