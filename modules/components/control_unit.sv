
module control_unit (

    input logic [6:0] opcode,

    output logic       Jump,
    output logic       Branch,

    output logic [1:0] ALUSrcA,
    output logic [1:0] ALUSrcB,

    output logic       MemRead,
    output logic       MemWrite,

    output logic [1:0] RegWDsrc,
    output logic       RegWrite

);

    // RV32I Opcodes

    localparam logic [6:0] OP_RTYPE = 7'b0110011;
    localparam logic [6:0] OP_ITYPE = 7'b0010011;

    localparam logic [6:0] OP_LOAD  = 7'b0000011;
    localparam logic [6:0] OP_STORE = 7'b0100011;

    localparam logic [6:0] OP_BRANCH = 7'b1100011;

    localparam logic [6:0] OP_LUI   = 7'b0110111;
    localparam logic [6:0] OP_AUIPC = 7'b0010111;

    localparam logic [6:0] OP_JAL  = 7'b1101111;
    localparam logic [6:0] OP_JALR = 7'b1100111;


    always_comb begin

        // Default values

        Jump     = 1'b0;
        Branch   = 1'b0;

        ALUSrcA  = 2'b00;
        ALUSrcB  = 2'b00;

        MemRead  = 1'b0;
        MemWrite = 1'b0;

        RegWDsrc = 2'b00;
        RegWrite = 1'b0;


        case (opcode)

            // R-type: ADD, SUB, AND, OR, XOR, etc.
            OP_RTYPE: begin

                RegWrite = 1'b1;

            end


            // I-type arithmetic: ADDI, SLTI, ANDI, etc.
            OP_ITYPE: begin

                ALUSrcB = 2'b01;

                RegWrite = 1'b1;

            end


            // Load: LB, LH, LW, LBU, LHU
            OP_LOAD: begin

                ALUSrcB = 2'b01;

                MemRead = 1'b1;

                RegWDsrc = 2'b01;

                RegWrite = 1'b1;

            end


            // Store: SB, SH, SW
            OP_STORE: begin

                ALUSrcB = 2'b01;

                MemWrite = 1'b1;

            end


            // Conditional branches
            OP_BRANCH: begin

                Branch = 1'b1;

            end


            // LUI: rd = immediate
            OP_LUI: begin

                ALUSrcA = 2'b10;
                ALUSrcB = 2'b01;

                RegWrite = 1'b1;

            end


            // AUIPC: rd = PC + immediate
            OP_AUIPC: begin

                ALUSrcA = 2'b01;
                ALUSrcB = 2'b01;

                RegWrite = 1'b1;

            end


            // JAL: rd = PC + 4
            OP_JAL: begin

                Jump = 1'b1;

                RegWDsrc = 2'b10;

                RegWrite = 1'b1;

            end


            // JALR: rd = PC + 4
            OP_JALR: begin

                Jump = 1'b1;

                RegWDsrc = 2'b10;

                RegWrite = 1'b1;

            end


            default: begin

                // All controls remain disabled.

            end

        endcase

    end

endmodule
