module mini_adder#(
    parameter DATA_WIDTH = 32
) (
    input logic [DATA_WIDTH-1:0] data_in_a,
    input logic [DATA_WIDTH-1:0] data_in_b,
    output logic [DATA_WIDTH-1:0] result
);

always_comb begin
    result = data_in_a+data_in_b;
end
    
endmodule