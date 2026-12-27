module Jump_logic (
    input logic [31:0] EX_current_PC,
    input logic [31:0] EX_immediate,
    input logic [31:0] EX_read_data1,
    input logic [6:0] EX_opcode,

    output logic [31:0] EX_Jump_target
);

always_comb begin
    EX_Jump_target = '0;

    case (EX_opcode)

        // JAL
        7'b1101111:
            EX_Jump_target =
                EX_current_PC + EX_immediate;

        // JALR
        7'b1100111:
            EX_Jump_target =
                (EX_read_data1 + EX_immediate)
                & 32'hFFFFFFFE;

        default:
            EX_Jump_target = '0;
    endcase
end
    
endmodule