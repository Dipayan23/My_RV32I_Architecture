
module WB_core (

    input logic [31:0] WB_ALUResult,
    input logic [31:0] WB_read_data,
    input logic [31:0] WB_PC_plus4,

    input logic [4:0] WB_rd,

    input logic [1:0] WB_RegWDsrc,
    input logic WB_RegWrite,

    output logic [31:0] WB_result,

    output logic [4:0] WB_dest_register,
    output logic WB_regWrite_out

);

    // Write-back selection

    always_comb begin

        case (WB_RegWDsrc)

            // ALU result
            2'b00:
                WB_result = WB_ALUResult;

            // Memory read data
            2'b01:
                WB_result = WB_read_data;

            // PC + 4 (JAL / JALR)
            2'b10:
                WB_result = WB_PC_plus4;

            default:
                WB_result = '0;

        endcase

    end

    // Register file interface

    assign WB_dest_register = WB_rd;

    assign WB_regWrite_out = WB_RegWrite;

endmodule
