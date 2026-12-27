
module branch_predictor #(
    parameter int BHT_ENTRIES = 256,
    parameter int INDEX_BITS = $clog2(BHT_ENTRIES)
) (
    input logic clk,
    input logic rst,

    // Instruction Fetch Stage
    input logic [31:0] IF_PC,
    input logic [31:0] instruction,

    // Execute Stage: Branch Resolution
    input logic        EX_Branch,
    input logic [31:0] EX_PC,
    input logic        EX_Branch_taken,

    output logic       Branch_EST,
    output logic [31:0] Branch_Target   
);

    // ------------------------------------------------
    // Instruction Decode
    // ------------------------------------------------

    logic [6:0] opcode;
    logic [31:0] immediate;

    logic is_branch_instruction;

    assign opcode = instruction[6:0];

    // RISC-V B-type immediate
    assign immediate = {
        {19{instruction[31]}},
        instruction[31],
        instruction[7],
        instruction[30:25],
        instruction[11:8],
        1'b0
    };

    assign is_branch_instruction =
        (opcode == opcode_pkg::OPCODE_BRANCH);


    // ------------------------------------------------
    // Branch History Table
    // ------------------------------------------------

    logic [1:0] BHT [0:BHT_ENTRIES-1];

    logic [INDEX_BITS-1:0] IF_BHT_index;
    logic [INDEX_BITS-1:0] EX_BHT_index;

    integer i;

    assign IF_BHT_index = IF_PC[INDEX_BITS+1:2];

    assign EX_BHT_index = EX_PC[INDEX_BITS+1:2];


    // ------------------------------------------------
    // Prediction Logic
    // ------------------------------------------------

    always_comb begin

        Branch_EST = 1'b0;
        Branch_Target = 32'b0;

        if (is_branch_instruction) begin

            Branch_EST = BHT[IF_BHT_index][1];

            Branch_Target = IF_PC + immediate;

        end

    end


    // ------------------------------------------------
    // BHT Update Logic
    // ------------------------------------------------

    always_ff @(posedge clk or negedge rst) begin

        if (!rst) begin

            // Initialize all entries to Weakly Not Taken
            for (i = 0; i < BHT_ENTRIES; i = i + 1) begin
                BHT[i] <= 2'b01;
            end

        end

        else if (EX_Branch) begin

            if (EX_Branch_taken) begin

                // Increment: Saturating at 11
                if (BHT[EX_BHT_index] != 2'b11) begin
                    BHT[EX_BHT_index] <=
                        BHT[EX_BHT_index] + 2'b01;
                end

            end

            else begin

                // Decrement: Saturating at 00
                if (BHT[EX_BHT_index] != 2'b00) begin
                    BHT[EX_BHT_index] <=
                        BHT[EX_BHT_index] - 2'b01;
                end

            end

        end

    end

endmodule
