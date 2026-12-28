module core (
    input logic clk,
    input logic rst
);

logic stall;
logic ID_EX_Flush;
logic flush;

// ============================================================
//                    IF STAGE SIGNALS
// ============================================================

logic [31:0] IF_current_pc_addr;
logic [31:0] IF_instruction;
logic        IF_Branch_EST;

// ============================================================
//                    IF/ID REGISTER
// ============================================================

logic [31:0] ID_current_pc_addr;
logic [31:0] ID_instruction;
logic        ID_Branch_EST;

// ============================================================
//                    ID STAGE SIGNALS
// ============================================================

logic [31:0] ID_read_data1;
logic [31:0] ID_read_data2;
logic [4:0]  ID_rd;

logic [6:0]  ID_opcode;
logic [2:0]  ID_funct3;
logic [6:0]  ID_funct7;
logic [31:0] ID_immediate;

logic ID_Jump;
logic ID_Branch;
logic [1:0] ID_ALUSrcA;
logic [1:0] ID_ALUSrcB;
logic ID_MemRead;
logic ID_MemWrite;
logic [1:0] ID_RegWDsrc;
logic ID_RegWrite;

logic [4:0] ID_rs1;
logic [4:0] ID_rs2;

// ============================================================
//                    ID/EX REGISTER
// ============================================================

logic [31:0] EX_current_PC;

logic [6:0]  EX_opcode;
logic [2:0]  EX_funct3;
logic [6:0]  EX_funct7;
logic [31:0] EX_immediate;

logic EX_Jump;
logic EX_Branch;
logic [1:0] EX_ALUSrcA;
logic [1:0] EX_ALUSrcB;
logic EX_MemRead;
logic EX_MemWrite;
logic [1:0] EX_RegWDsrc;
logic EX_RegWrite;

logic [4:0] EX_rs1;
logic [4:0] EX_rs2;
logic [31:0] EX_read_data1;
logic [31:0] EX_read_data2;
logic [4:0]  EX_rd;
logic        EX_Branch_EST;


// ============================================================
//                    EX STAGE SIGNALS
// ============================================================

logic [31:0] EX_alu_result;
logic [31:0] EX_Branch_actual_target;
logic [31:0] EX_Jump_target;

logic [3:0] EX_alu_op;

logic EX_Branch_mispredict;
logic EX_Branch_taken;  

// ============================================================
//                    EX/MEM REGISTER
// ============================================================

logic [6:0] EX_MEM_opcode;
logic [2:0] EX_MEM_funct3;

logic [31:0] MEM_ALUResult;
logic [31:0] MEM_read_data2;
logic [4:0]  MEM_rd;

logic MEM_MemRead;
logic MEM_MemWrite;
logic [1:0] MEM_RegWDsrc;
logic MEM_RegWrite;

logic [31:0] MEM_current_PC;

// ============================================================
//                    MEM STAGE SIGNALS
// ============================================================

logic [31:0] MEM_memory_read_data;

// ============================================================
//                    MEM/WB REGISTER
// ============================================================

logic [31:0] WB_current_PC;
logic [31:0] WB_ALUResult;
logic [31:0] WB_read_data;
logic [31:0] WB_PC_plus4;

logic [4:0] WB_rd;

logic [1:0] WB_RegWDsrc;
logic WB_RegWrite;

// ============================================================
//                    WB STAGE SIGNALS
// ============================================================

logic [31:0] WB_result;
logic [4:0]  WB_dest_register;

// ============================================================
//                     FORWARD UNIT SIGNALS
// ============================================================

logic        FU_readA;
logic        FU_readB;

logic [31:0] FU_resultA;
logic [31:0] FU_resultB;

// ============================================================
//                    INSTRUCTION FETCH
// ============================================================

IF_core IF_core_inst (
    .clk(clk),
    .rst(rst),
    .stall(stall),

    .EX_Jump(EX_Jump),
    .EX_Jump_target(EX_Jump_target),
    .EX_PC(EX_current_PC),
    .Branch_mispredict(EX_Branch_mispredict),
    .EX_Branch_taken(EX_Branch_taken),
    .EX_Branch_actual_target(EX_Branch_actual_target),
    .EX_Branch(EX_Branch),

    .current_PC(IF_current_pc_addr),
    .instruction(IF_instruction),
    .Branch_EST(IF_Branch_EST),
    .flush(flush)
);


// ============================================================
//                    IF/ID PIPELINE REGISTER
// ============================================================

IF_ID_Register IF_ID_Register_inst (
    .clk(clk),
    .rst(rst),
    .stall(stall),
    .flush(flush),

    .IF_current_pc_addr(IF_current_pc_addr),
    .IF_instruction(IF_instruction),
    .IF_Branch_EST(IF_Branch_EST),

    .ID_Branch_EST(ID_Branch_EST),
    .ID_current_pc_addr(ID_current_pc_addr),
    .ID_instruction(ID_instruction)
);


// ============================================================
//                    INSTRUCTION DECODE
// ============================================================

ID_core ID_core_inst (
    .clk(clk),
    .rst(rst),

    .ID_instruction(ID_instruction),

    // Writeback feedback
    .WB_regWrite(WB_RegWrite),
    .WB_rd(WB_dest_register),
    .WB_write_data(WB_result),

    // Register file outputs
    .ID_read_data1(ID_read_data1),
    .ID_read_data2(ID_read_data2),
    .ID_rd(ID_rd),

    // Instruction decoding
    .ID_opcode(ID_opcode),
    .ID_funct3(ID_funct3),
    .ID_funct7(ID_funct7),
    .ID_immediate(ID_immediate),

    // Control signals
    .ID_Jump(ID_Jump),
    .ID_Branch(ID_Branch),
    .ID_ALUSrcA(ID_ALUSrcA),
    .ID_ALUSrcB(ID_ALUSrcB),
    .ID_MemRead(ID_MemRead),
    .ID_MemWrite(ID_MemWrite),
    .ID_RegWDsrc(ID_RegWDsrc),
    .ID_RegWrite(ID_RegWrite),
    .ID_rs1(ID_rs1),
    .ID_rs2(ID_rs2)
);


// ============================================================
//                    ID/EX PIPELINE REGISTER
// ============================================================

ID_EX_Register ID_EX_Register_inst (
    .clk(clk),
    .rst(rst),
    .ID_EX_Flush(ID_EX_Flush),
    .flush(flush),

    // ID stage inputs
    .ID_current_PC(ID_current_pc_addr),
    .ID_opcode(ID_opcode),
    .ID_funct3(ID_funct3),
    .ID_funct7(ID_funct7),
    .ID_immediate(ID_immediate),

    // Control signals
    .ID_Jump(ID_Jump),
    .ID_Branch(ID_Branch),
    .ID_ALUSrcA(ID_ALUSrcA),
    .ID_ALUSrcB(ID_ALUSrcB),
    .ID_MemRead(ID_MemRead),
    .ID_MemWrite(ID_MemWrite),
    .ID_RegWDsrc(ID_RegWDsrc),
    .ID_RegWrite(ID_RegWrite),

    // Register file data
    .ID_read_data1(ID_read_data1),
    .ID_read_data2(ID_read_data2),
    .ID_rd(ID_rd),
    .ID_Branch_EST(ID_Branch_EST),
    .ID_rs1(ID_rs1),
    .ID_rs2(ID_rs2),

    // EX stage outputs
    .EX_current_PC(EX_current_PC),
    .EX_opcode(EX_opcode),
    .EX_funct3(EX_funct3),
    .EX_funct7(EX_funct7),
    .EX_immediate(EX_immediate),

    // Control signals
    .EX_Jump(EX_Jump),
    .EX_Branch(EX_Branch),
    .EX_ALUSrcA(EX_ALUSrcA),
    .EX_ALUSrcB(EX_ALUSrcB),
    .EX_MemRead(EX_MemRead),
    .EX_MemWrite(EX_MemWrite),
    .EX_RegWDsrc(EX_RegWDsrc),
    .EX_RegWrite(EX_RegWrite),

    // Register file data
    .EX_read_data1(EX_read_data1),
    .EX_read_data2(EX_read_data2),
    .EX_rd(EX_rd),
    .EX_Branch_EST(EX_Branch_EST),
    .EX_rs1(EX_rs1),
    .EX_rs2(EX_rs2)
);


// ============================================================
//                    EXECUTE STAGE
// ============================================================

EX_core EX_core_inst (
    .EX_current_PC(EX_current_PC),
    .EX_opcode(EX_opcode),
    .EX_funct3(EX_funct3),
    .EX_funct7(EX_funct7),
    .EX_immediate(EX_immediate),

    // Control signals
    .EX_Branch(EX_Branch),
    .EX_ALUSrcA(EX_ALUSrcA),
    .EX_ALUSrcB(EX_ALUSrcB),

    //Forward signals
    .FU_readA(FU_readA),
    .FU_readB(FU_readB),
    .FU_resultA(FU_resultA),
    .FU_resultB(FU_resultB),

    // Register file data
    .EX_read_data1(EX_read_data1),
    .EX_read_data2(EX_read_data2),
    .EX_Branch_EST(EX_Branch_EST),

    // Outputs
    .EX_Branch_mispredict(EX_Branch_mispredict),
    .EX_Branch_taken(EX_Branch_taken),
    .EX_Branch_actual_target(EX_Branch_actual_target),
    .EX_alu_op(EX_alu_op),
    .EX_alu_result(EX_alu_result),
    .EX_Jump_target(EX_Jump_target)

);


// ============================================================
//                    EX/MEM PIPELINE REGISTER
// ============================================================

EX_MEM_Register EX_MEM_Register_inst (
    .clk(clk),
    .rst(rst),

    // EX stage inputs
    .EX_opcode(EX_opcode),
    .EX_funct3(EX_funct3),
    .EX_ALUResult(EX_alu_result),
    .EX_read_data2(EX_read_data2),
    .EX_rd(EX_rd),

    // Control signals
    .EX_MemRead(EX_MemRead),
    .EX_MemWrite(EX_MemWrite),
    .EX_RegWDsrc(EX_RegWDsrc),
    .EX_RegWrite(EX_RegWrite),

    .EX_current_PC(EX_current_PC),

    // MEM stage outputs
    .MEM_opcode(EX_MEM_opcode),
    .MEM_funct3(EX_MEM_funct3),
    .MEM_ALUResult(MEM_ALUResult),
    .MEM_read_data2(MEM_read_data2),
    .MEM_rd(MEM_rd),

    // Control signals
    .MEM_MemRead(MEM_MemRead),
    .MEM_MemWrite(MEM_MemWrite),
    .MEM_RegWDsrc(MEM_RegWDsrc),
    .MEM_RegWrite(MEM_RegWrite),

    .MEM_current_PC(MEM_current_PC)
);


// ============================================================
//                    MEMORY ACCESS STAGE
// ============================================================

MEM_core MEM_core_inst (
    .clk(clk),
    .rst(rst),

    .MEM_alu_result(MEM_ALUResult),
    .MEM_MemWrite(MEM_MemWrite),
    .MEM_MemRead(MEM_MemRead),
    .MEM_read_dataB(MEM_read_data2),

    .MEM_memory_read_data(MEM_memory_read_data)
);


// ============================================================
//                    MEM/WB PIPELINE REGISTER
// ============================================================

MEM_WB_Register MEM_WB_Register_inst (
    .clk(clk),
    .rst(rst),

    // MEM stage inputs
    .MEM_current_PC(MEM_current_PC),
    .MEM_ALUResult(MEM_ALUResult),
    .MEM_read_data(MEM_memory_read_data),

    // PC + 4
    .MEM_PC_plus4(MEM_current_PC + 32'd4),

    .MEM_rd(MEM_rd),

    // Control signals
    .MEM_RegWDsrc(MEM_RegWDsrc),
    .MEM_RegWrite(MEM_RegWrite),

    // WB stage outputs
    .WB_current_PC(WB_current_PC),
    .WB_ALUResult(WB_ALUResult),
    .WB_read_data(WB_read_data),
    .WB_PC_plus4(WB_PC_plus4),

    .WB_rd(WB_rd),

    // Control signals
    .WB_RegWDsrc(WB_RegWDsrc),
    .WB_RegWrite(WB_RegWrite)
);


// ============================================================
//                    WRITEBACK STAGE
// ============================================================

WB_core WB_core_inst (
    .WB_current_PC(WB_current_PC),
    .WB_ALUResult(WB_ALUResult),
    .WB_read_data(WB_read_data),
    .WB_PC_plus4(WB_PC_plus4),

    .WB_rd(WB_rd),
    .WB_RegWDsrc(WB_RegWDsrc),
    .WB_RegWrite(WB_RegWrite),

    .WB_result(WB_result),
    .WB_dest_register(WB_dest_register)
);

// ============================================================
//                    FORWARD UNIT STAGE
// ============================================================

forward_unit forward_unit_inst (
    .MEM_rd(MEM_rd),
    .MEM_RegWrite(MEM_RegWrite),
    .MEM_ALUResult(MEM_ALUResult),

    .WB_rd(WB_rd),
    .WB_RegWrite(WB_RegWrite),
    .WB_WriteBackData(WB_result),

    .EX_ALUSrcA(EX_ALUSrcA),
    .EX_ALUSrcB(EX_ALUSrcB),
    .EX_rs1(EX_rs1),
    .EX_rs2(EX_rs2),
    .FU_readA(FU_readA),
    .FU_readB(FU_readB),
    .FU_resultA(FU_resultA),
    .FU_resultB(FU_resultB)
);

// ============================================================
//                     HAZARD UNIT
// ============================================================

hazard_unit hazard_unit_inst (
    .EX_MemRead(EX_MemRead),
    .EX_rd(EX_rd),
    .ID_opcode(ID_opcode),
    .rs1(ID_rs1),
    .rs2(ID_rs2),
    .stall(stall),
    .ID_EX_Flush(ID_EX_Flush)
);

endmodule
