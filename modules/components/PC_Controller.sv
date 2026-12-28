module PC_Controller (
    input logic [31:0] current_PC,

    input logic EX_Jump,
    input logic [31:0] EX_Jump_target,

    input logic Branch_EST,
    input logic [31:0] Branch_Prediction_target,

    input logic [31:0] Branch_actual_target,
    input logic Branch_mispredict,

    output logic [31:0] next_PC,
    output logic flush

);

always_comb begin

    flush = Branch_mispredict || EX_Jump;

    next_PC = current_PC + 32'd4;
    if(EX_Jump) begin
        next_PC = EX_Jump_target;
    end
    else if (Branch_mispredict) begin
        next_PC = Branch_actual_target;
    end
    else if (Branch_EST) begin
        next_PC = Branch_Prediction_target;
    end
end
    
endmodule