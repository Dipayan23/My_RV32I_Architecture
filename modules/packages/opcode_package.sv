package opcode_pkg;
    typedef enum logic [6:0] {
        // RV32I Opcodes
    OPCODE_R_TYPE = 7'b0110011,
    OPCODE_I_TYPE = 7'b0010011,
    OPCODE_LOAD   = 7'b0000011,
    OPCODE_STORE  = 7'b0100011,
    OPCODE_BRANCH = 7'b1100011,
    OPCODE_AUIPC  = 7'b0010111,
    OPCODE_JAL    = 7'b1101111,
    OPCODE_JALR   = 7'b1100111
    }opcode_signal_t;
endpackage