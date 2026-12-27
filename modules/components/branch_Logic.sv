module branch_logic (
    input logic [31:0] PC,
    input logic        Branch,
    input logic        Branch_EST,

    input logic [31:0] EX_Immediate,
    input logic [2:0]  funct3,

    input logic        ALUzero,

    output logic       Branch_mispredict,
    output logic  Branch_taken,
    output logic [31:0] Branch_actual_target
);

    logic [31:0] Branch_Target;
    logic [31:0] next_PC;

    assign next_PC = PC + 32'd4;

    assign Branch_Target = PC + EX_Immediate;

    always_comb begin

        Branch_taken = 1'b0;

        if (Branch) begin

            case (funct3)

                // BEQ
                3'b000:
                    Branch_taken = ALUzero;

                // BNE
                3'b001:
                    Branch_taken = ~ALUzero;

                // BLT
                3'b100:
                    Branch_taken = ~ALUzero;

                // BGE
                3'b101:
                    Branch_taken = ALUzero;

                // BLTU
                3'b110:
                    Branch_taken = ~ALUzero;

                // BGEU
                3'b111:
                    Branch_taken = ALUzero;

                default:
                    Branch_taken = 1'b0;

            endcase

        end

    end

    // Direction misprediction
    assign Branch_mispredict = Branch && 
                               (Branch_EST ^ Branch_taken);

    // Actual next PC
    assign Branch_actual_target =
        Branch_taken ? Branch_Target : next_PC;

endmodule
