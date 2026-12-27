module mux #(
    parameter DATA_WIDTH = 32,
    parameter NUM_INPUT = 4,
    parameter SEL_WIDTH = (NUM_INPUT > 1) ? $clog2(NUM_INPUT) : 1
) (
    input logic [DATA_WIDTH-1:0] data_in [NUM_INPUT-1:0],
    input logic [SEL_WIDTH-1:0] sel,
    output logic [DATA_WIDTH-1:0] data_out
);

    always_comb begin
        data_out = '0;

        if (sel < NUM_INPUT) begin
            data_out = data_in[sel];
        end
    end

endmodule