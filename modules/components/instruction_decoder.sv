module instruction_decoder (
    input logic [31:0] instruction,
    output logic [2:0] instruction_type,
    output logic [4:0] rs1,
    output logic [4:0] rs2,
    output logic [4:0] rd,
    output logic [6:0] opcode,
    output logic [2:0] funct3,
    output logic [6:0] funct7
);

always_comb begin
    funct3 = instruction[14:12];
    funct7 = instruction[31:25];
    opcode = instruction[6:0];

    rs1 = instruction[19:15];
    rs2 = instruction[24:20];
    rd = instruction[11:7];

    case (instruction[6:0])
        7'b0110011:begin
            instruction_type = 3'b000;  // R Type
        end
        7'b0010011,7'b0000011:begin
            instruction_type = 3'b001;  // I Type
        end
        7'b0100011:begin
            instruction_type = 3'b010;  // S Type
        end
        7'b1100011:begin
            instruction_type = 3'b011;  // B Type
        end
        7'b1101111:begin
            instruction_type = 3'b100;  // J Type
        end
        7'b0110111,7'b0010111:begin
            instruction_type = 3'b101; // LUI/AUIPC
        end
        7'b1100111:begin
            instruction_type = 3'b110;
        end
        default: instruction_type = 3'b111;
    endcase
end
    
endmodule