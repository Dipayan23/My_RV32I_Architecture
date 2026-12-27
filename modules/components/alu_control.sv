module alu_control (
    input  logic [6:0] opcode,
    input  logic [2:0] funct3,
    input  logic [6:0] funct7,

    output logic [3:0] alu_op
);

    import alu_pkg::*;
    import opcode_pkg::*;

    always_comb begin

        // Default operation
        alu_op = ALU_ADD;

        case (opcode)

            // ==================================
            // R-TYPE INSTRUCTIONS
            // ==================================
            OPCODE_R_TYPE: begin

                case (funct3)

                    3'b000: begin
                        case (funct7)
                            7'b0000000: alu_op = ALU_ADD;
                            7'b0100000: alu_op = ALU_SUB;
                            default:    alu_op = ALU_ADD;
                        endcase
                    end

                    3'b001: begin
                        if (funct7 == 7'b0000000)
                            alu_op = ALU_SLL;
                    end

                    3'b010: begin
                        if (funct7 == 7'b0000000)
                            alu_op = ALU_SLT;
                    end

                    3'b011: begin
                        if (funct7 == 7'b0000000)
                            alu_op = ALU_SLTU;
                    end

                    3'b100: begin
                        if (funct7 == 7'b0000000)
                            alu_op = ALU_XOR;
                    end

                    3'b101: begin
                        case (funct7)
                            7'b0000000: alu_op = ALU_SRL;
                            7'b0100000: alu_op = ALU_SRA;
                            default:    alu_op = ALU_ADD;
                        endcase
                    end

                    3'b110: begin
                        if (funct7 == 7'b0000000)
                            alu_op = ALU_OR;
                    end

                    3'b111: begin
                        if (funct7 == 7'b0000000)
                            alu_op = ALU_AND;
                    end

                    default: alu_op = ALU_ADD;

                endcase

            end

            // ==================================
            // I-TYPE ALU INSTRUCTIONS
            // ==================================
            OPCODE_I_TYPE: begin

                case (funct3)

                    3'b000: alu_op = ALU_ADD;  // ADDI
                    3'b010: alu_op = ALU_SLT;  // SLTI
                    3'b011: alu_op = ALU_SLTU; // SLTIU
                    3'b100: alu_op = ALU_XOR;  // XORI
                    3'b110: alu_op = ALU_OR;   // ORI
                    3'b111: alu_op = ALU_AND;  // ANDI

                    3'b001: begin
                        if (funct7 == 7'b0000000)
                            alu_op = ALU_SLL;
                    end

                    3'b101: begin
                        case (funct7)
                            7'b0000000: alu_op = ALU_SRL;
                            7'b0100000: alu_op = ALU_SRA;
                            default:    alu_op = ALU_ADD;
                        endcase
                    end

                    default: alu_op = ALU_ADD;

                endcase

            end

            // ==================================
            // LOAD / STORE
            // ==================================
            OPCODE_LOAD,
            OPCODE_STORE: begin
                alu_op = ALU_ADD;
            end

            // ==================================
            // BRANCH INSTRUCTIONS
            // ==================================
            OPCODE_BRANCH: begin

                case (funct3)

                    3'b000,
                    3'b001: alu_op = ALU_SUB;

                    3'b100,
                    3'b101: alu_op = ALU_SLT;

                    3'b110,
                    3'b111: alu_op = ALU_SLTU;

                    default: alu_op = ALU_ADD;

                endcase

            end

            // ==================================
            // U-TYPE INSTRUCTIONS
            // ==================================
            OPCODE_AUIPC: begin
                alu_op = ALU_ADD;
            end

            // ==================================
            // JUMP INSTRUCTIONS
            // ==================================
            OPCODE_JAL,
            OPCODE_JALR: begin
                alu_op = ALU_ADD;
            end

            default: alu_op = ALU_ADD;

        endcase

    end

endmodule
