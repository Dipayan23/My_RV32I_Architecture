
// Module for the core of the program counter
module program_counter_core #(
        parameter address_width = 32
    ) ( 
        input logic clk,
        input logic rst,
        input logic stall,
        input logic [address_width-1:0] next_pc_addr,
        output logic [address_width-1:0] current_pc_addr
    );

        always_ff @( posedge clk or negedge rst) begin
            if(!rst)begin
                current_pc_addr<='0;
            end
            else if(!stall) begin
                current_pc_addr<=next_pc_addr;
            end
        end
    
endmodule
