module immediate_generator (
    input logic [2:0] instruction_type,
    input logic [31:0] instruction,
    output logic [31:0] immediate
);

always_comb begin
    case (instruction_type)
        3'b000:begin    // For R Type of Instructions
            immediate = 32'b0;
        end 
        3'b001:begin    // For I type of instructions
            immediate = {{20{instruction[31]}},instruction[31:20]};
        end
        3'b010:begin    // For S type of instructions
            immediate = {{20{instruction[31]}},instruction[31:25],instruction[11:7]};
        end
        3'b011:begin    // For B type of instructions
            immediate = {{19{instruction[31]}},instruction[31],instruction[7],instruction[30:25],instruction[11:8],1'b0};
        end
        3'b101:begin    // For U type of instruction
            immediate = {instruction[31:12], 12'b0};
        end
        3'b100:begin    // For J type of instruction
            immediate = {{11{instruction[31]}},instruction[31],instruction[10:1],instruction[11],instruction[19:12],1'b0};
        end
        3'b110:begin    //JALR type instruction
            immediate = {{20{instruction[31]}},instruction[31:20]};
        end
        default:begin
            immediate = 32'b0;
        end 
    endcase
end
    
endmodule