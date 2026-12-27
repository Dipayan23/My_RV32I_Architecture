
module MEM_WB_Register (

    input logic clk,
    input logic rst,

    // =================================
    // MEM Stage Inputs
    // =================================

    input logic [31:0] MEM_current_PC,
    input logic [31:0] MEM_ALUResult,
    input logic [31:0] MEM_read_data,
    input logic [31:0] MEM_PC_plus4,

    input logic [4:0] MEM_rd,

    // Control Signals
    input logic [1:0] MEM_RegWDsrc,
    input logic       MEM_RegWrite,


    // =================================
    // WB Stage Outputs
    // =================================

    output logic [31:0] WB_current_PC,
    output logic [31:0] WB_ALUResult,
    output logic [31:0] WB_read_data,
    output logic [31:0] WB_PC_plus4,

    output logic [4:0] WB_rd,

    // Control Signals
    output logic [1:0] WB_RegWDsrc,
    output logic       WB_RegWrite

);


    // =================================
    // Sequential Logic
    // =================================

    always_ff @(posedge clk or negedge rst) begin

        if (!rst) begin

            // Data
            WB_ALUResult <= '0;
            WB_read_data <= '0;
            WB_PC_plus4  <= '0;
            WB_current_PC <= '0;

            // Destination Register
            WB_rd <= '0;

            // Control Signals
            WB_RegWDsrc <= '0;
            WB_RegWrite <= 1'b0;

        end

        else begin

            // Data
            WB_current_PC <= MEM_current_PC;
            WB_ALUResult <= MEM_ALUResult;
            WB_read_data <= MEM_read_data;
            WB_PC_plus4  <= MEM_PC_plus4;

            // Destination Register
            WB_rd <= MEM_rd;

            // Control Signals
            WB_RegWDsrc <= MEM_RegWDsrc;
            WB_RegWrite <= MEM_RegWrite;

        end

    end

endmodule
