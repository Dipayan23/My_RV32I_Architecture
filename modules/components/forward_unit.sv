
module forward_unit (

    // MEM stage
    input logic [4:0] MEM_rd,
    input logic       MEM_RegWrite,
    input logic [31:0] MEM_ALUresult,

    // WB stage
    input logic [4:0] WB_rd,
    input logic       WB_RegWrite,
    input logic [31:0] WB_WriteBackData,

    // EX stage
    input logic [1:0] EX_ALUsrcA,
    input logic [1:0] EX_ALUsrcB,

    input logic [4:0] EX_rs1,
    input logic [4:0] EX_rs2,

    // Forwarding outputs
    output logic        FU_readA,
    output logic        FU_readB,

    output logic [31:0] FU_resultA,
    output logic [31:0] FU_resultB
);

always_comb begin

    // Default values
    FU_readA   = 1'b0;
    FU_readB   = 1'b0;

    FU_resultA = 32'b0;
    FU_resultB = 32'b0;


    // Forwarding for operand A
    if (EX_ALUsrcA == 2'b00) begin

        // MEM forwarding (higher priority)
        if (MEM_RegWrite &&
            (MEM_rd != 5'd0) &&
            (EX_rs1 == MEM_rd)) begin

            FU_readA   = 1'b1;
            FU_resultA = MEM_ALUresult;

        end

        // WB forwarding
        else if (WB_RegWrite &&
                 (WB_rd != 5'd0) &&
                 (EX_rs1 == WB_rd)) begin

            FU_readA   = 1'b1;
            FU_resultA = WB_WriteBackData;

        end

    end


    // Forwarding for operand B
    if (EX_ALUsrcB == 2'b00) begin

        // MEM forwarding (higher priority)
        if (MEM_RegWrite &&
            (MEM_rd != 5'd0) &&
            (EX_rs2 == MEM_rd)) begin

            FU_readB   = 1'b1;
            FU_resultB = MEM_ALUresult;

        end

        // WB forwarding
        else if (WB_RegWrite &&
                 (WB_rd != 5'd0) &&
                 (EX_rs2 == WB_rd)) begin

            FU_readB   = 1'b1;
            FU_resultB = WB_WriteBackData;

        end

    end

end

endmodule
