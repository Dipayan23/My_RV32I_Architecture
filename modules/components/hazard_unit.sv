
module hazard_unit (

    // EX stage information
    input logic       EX_MemRead,
    input logic [4:0] EX_rd,

    // ID stage information
    input logic [6:0] ID_opcode,
    input logic [4:0] rs1,
    input logic [4:0] rs2,

    // Hazard control outputs
    output logic stall,
    output logic ID_EX_Flush

);

    import opcode_pkg::*;

    logic uses_of_rs1;
    logic uses_of_rs2;

    logic load_use_hazard;

    always_comb begin

        // Default values
        uses_of_rs1 = 1'b0;
        uses_of_rs2 = 1'b0;

        // Determine source register usage
        case (ID_opcode)

            // R-type: ADD, SUB, AND, OR, XOR, etc.
            OPCODE_R_TYPE: begin
                uses_of_rs1 = 1'b1;
                uses_of_rs2 = 1'b1;
            end

            // I-type: ADDI, ANDI, ORI, etc.
            // Load: LW, LH, LB, etc.
            OPCODE_I_TYPE,
            OPCODE_LOAD: begin
                uses_of_rs1 = 1'b1;
                uses_of_rs2 = 1'b0;
            end

            // S-type: SW, SH, SB
            // B-type: BEQ, BNE, BLT, etc.
            OPCODE_STORE,
            OPCODE_BRANCH: begin
                uses_of_rs1 = 1'b1;
                uses_of_rs2 = 1'b1;
            end

            // JALR uses rs1
            OPCODE_JALR: begin
                uses_of_rs1 = 1'b1;
                uses_of_rs2 = 1'b0;
            end

            // JAL, LUI, AUIPC
            default: begin
                uses_of_rs1 = 1'b0;
                uses_of_rs2 = 1'b0;
            end

        endcase

        // Load-use hazard detection
        load_use_hazard = EX_MemRead &&
                          (EX_rd != 5'd0) &&
                          (
                              (uses_of_rs1 && (EX_rd == rs1)) ||
                              (uses_of_rs2 && (EX_rd == rs2))
                          );

        // Stall control
        stall       = load_use_hazard;
        ID_EX_Flush = load_use_hazard;

    end

endmodule
