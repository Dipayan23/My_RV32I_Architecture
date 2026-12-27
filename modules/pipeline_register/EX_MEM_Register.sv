
module EX_MEM_Register (

    input logic clk,
    input logic rst,

    // =================================
    // EX Stage Inputs
    // =================================

    input logic [6:0]  EX_opcode,
    input logic [2:0]  EX_funct3,

    input logic [31:0] EX_ALUResult,
    input logic [31:0] EX_read_data2,

    input logic [4:0] EX_rd,

    // Control Signals
    input logic       EX_MemRead,
    input logic       EX_MemWrite,
    input logic [1:0] EX_RegWDsrc,
    input logic       EX_RegWrite,

    input logic [31:0] EX_current_PC,


    // =================================
    // MEM Stage Outputs
    // =================================

    output logic [6:0]  MEM_opcode,
    output logic [2:0]  MEM_funct3,

    output logic [31:0] MEM_ALUResult,
    output logic [31:0] MEM_read_data2,

    output logic [4:0] MEM_rd,

    // Control Signals
    output logic       MEM_MemRead,
    output logic       MEM_MemWrite,
    output logic [1:0] MEM_RegWDsrc,
    output logic       MEM_RegWrite,
    output logic [31:0] MEM_current_PC

);


    // =================================
    // Sequential Logic
    // =================================

    always_ff @(posedge clk or negedge rst) begin

        if (!rst) begin

            // Instruction Information
            MEM_opcode <= '0;
            MEM_funct3 <= '0;

            // Execution Results
            MEM_ALUResult  <= '0;
            MEM_read_data2 <= '0;

            // Destination Register
            MEM_rd <= '0;

            // Control Signals
            MEM_MemRead  <= 1'b0;
            MEM_MemWrite <= 1'b0;
            MEM_RegWDsrc <= '0;
            MEM_RegWrite <= 1'b0;
            MEM_current_PC<-32'b0;

        end

        else begin

            // Instruction Information
            MEM_opcode <= EX_opcode;
            MEM_funct3 <= EX_funct3;

            // Execution Results
            MEM_ALUResult  <= EX_ALUResult;
            MEM_read_data2 <= EX_read_data2;

            // Destination Register
            MEM_rd <= EX_rd;

            // Control Signals
            MEM_MemRead  <= EX_MemRead;
            MEM_MemWrite <= EX_MemWrite;
            MEM_RegWDsrc <= EX_RegWDsrc;
            MEM_RegWrite <= EX_RegWrite;
            MEM_current_PC<=EX_current_PC;

        end

    end

endmodule
