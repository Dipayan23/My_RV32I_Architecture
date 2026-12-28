
module ID_EX_Register (
    input logic clk,
    input logic rst,
    input logic flush,
    input logic ID_EX_Flush,

    // ==============================
    // ID Stage Inputs
    // ==============================
    input logic [31:0] ID_current_PC,
    input logic [6:0]  ID_opcode,
    input logic [2:0]  ID_funct3,
    input logic [6:0]  ID_funct7,
    input logic [31:0] ID_immediate,

    // Control Signals
    input logic       ID_Jump,
    input logic       ID_Branch,
    input logic [1:0] ID_ALUSrcA,
    input logic [1:0] ID_ALUSrcB,
    input logic       ID_MemRead,
    input logic       ID_MemWrite,
    input logic [1:0] ID_RegWDsrc,
    input logic       ID_RegWrite,
    input logic [4:0] ID_rs1,
    input logic [4:0] ID_rs2,

    // Register File Data
    input logic [31:0] ID_read_data1,
    input logic [31:0] ID_read_data2,
    input logic [4:0] ID_rd,
    input logic        ID_Branch_EST,


    // ==============================
    // EX Stage Outputs
    // ==============================

    output logic [31:0] EX_current_PC,
    output logic [6:0]  EX_opcode,
    output logic [2:0]  EX_funct3,
    output logic [6:0]  EX_funct7,
    output logic [31:0] EX_immediate,

    // Control Signals
    output logic       EX_Jump,
    output logic       EX_Branch,
    output logic [1:0] EX_ALUSrcA,
    output logic [1:0] EX_ALUSrcB,
    output logic       EX_MemRead,
    output logic       EX_MemWrite,
    output logic [1:0] EX_RegWDsrc,
    output logic       EX_RegWrite,
    output logic [4:0] EX_rs1,
    output logic [4:0] EX_rs2,

    // Register File Data
    output logic [31:0] EX_read_data1,
    output logic [31:0] EX_read_data2,
    output logic [4:0] EX_rd,
    output logic        EX_Branch_EST

);


    // ==============================
    // Sequential Logic
    // ==============================

    always_ff @(posedge clk or negedge rst) begin

        if (!rst) begin

            // Instruction Information
            EX_current_PC <= '0;
            EX_opcode    <= '0;
            EX_funct3    <= '0;
            EX_funct7    <= '0;
            EX_immediate <= '0;

            // Control Signals
            EX_Jump     <= 1'b0;
            EX_Branch   <= 1'b0;

            EX_ALUSrcA  <= '0;
            EX_ALUSrcB  <= '0;

            EX_MemRead  <= 1'b0;
            EX_MemWrite <= 1'b0;

            EX_RegWDsrc <= '0;
            EX_RegWrite <= 1'b0;

            EX_rs1<='0;
            EX_rs2<='0;

            // Register Data
            EX_read_data1 <= '0;
            EX_read_data2 <= '0;
            EX_rd<='0;
            EX_Branch_EST <= '0;

        end

        else if(ID_EX_Flush || flush)begin
            // Control Signals
            EX_Jump     <= 1'b0;
            EX_Branch   <= 1'b0;

            EX_ALUSrcA  <= '0;
            EX_ALUSrcB  <= '0;

            EX_MemRead  <= 1'b0;
            EX_MemWrite <= 1'b0;

            EX_RegWDsrc <= '0;
            EX_RegWrite <= 1'b0;
        end

        else begin

            // Instruction Information
            EX_current_PC <= ID_current_PC;
            EX_opcode    <= ID_opcode;
            EX_funct3    <= ID_funct3;
            EX_funct7    <= ID_funct7;
            EX_immediate <= ID_immediate;

            // Control Signals
            EX_Jump     <= ID_Jump;
            EX_Branch   <= ID_Branch;

            EX_ALUSrcA  <= ID_ALUSrcA;
            EX_ALUSrcB  <= ID_ALUSrcB;

            EX_MemRead  <= ID_MemRead;
            EX_MemWrite <= ID_MemWrite;

            EX_RegWDsrc <= ID_RegWDsrc;
            EX_RegWrite <= ID_RegWrite;

            EX_rs1<=ID_rs1;
            EX_rs2<=ID_rs2;

            // Register Data
            EX_read_data1 <= ID_read_data1;
            EX_read_data2 <= ID_read_data2;
            EX_rd <= ID_rd;
            EX_Branch_EST <= ID_Branch_EST;

        end

    end

endmodule
