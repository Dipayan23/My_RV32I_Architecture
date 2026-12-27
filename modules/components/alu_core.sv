
module arithmetic_unit #(
    parameter int WIDTH = 32
)(
    input  logic [WIDTH-1:0] a,
    input  logic [WIDTH-1:0] b,
    input  logic             sub,

    output logic [WIDTH-1:0] result
);

    logic [WIDTH-1:0] b_operand;

    always_comb begin

        b_operand = b ^ {WIDTH{sub}};

        result = a + b_operand + sub;

    end

endmodule


module logical_unit #(
    parameter int WIDTH = 32
)(
    input  logic [WIDTH-1:0] a,
    input  logic [WIDTH-1:0] b,

    input  logic [1:0] op,

    output logic [WIDTH-1:0] result
);

    localparam logic [1:0] LOGIC_AND = 2'b00;
    localparam logic [1:0] LOGIC_OR  = 2'b01;
    localparam logic [1:0] LOGIC_XOR = 2'b10;

    always_comb begin

        case (op)

            LOGIC_AND: result = a & b;

            LOGIC_OR:  result = a | b;

            LOGIC_XOR: result = a ^ b;

            default:   result = '0;

        endcase

    end

endmodule


module shift_unit #(
    parameter int WIDTH = 32
)(
    input  logic [WIDTH-1:0] a,
    input  logic [4:0]       shamt,

    input  logic [1:0]       op,

    output logic [WIDTH-1:0] result
);

    localparam logic [1:0] SHIFT_LEFT  = 2'b00;
    localparam logic [1:0] SHIFT_RIGHT = 2'b01;
    localparam logic [1:0] SHIFT_ARITH = 2'b10;

    always_comb begin

        case (op)

            SHIFT_LEFT:
                result = a << shamt;

            SHIFT_RIGHT:
                result = a >> shamt;

            SHIFT_ARITH:
                result = $signed(a) >>> shamt;

            default:
                result = '0;

        endcase

    end

endmodule


module comparison_unit #(
    parameter int WIDTH = 32
)(
    input  logic [WIDTH-1:0] a,
    input  logic [WIDTH-1:0] b,

    input  logic             unsigned_mode,

    output logic [WIDTH-1:0] result
);

    always_comb begin

        if (unsigned_mode) begin

            result = (a < b) ? 32'd1 : 32'd0;

        end
        else begin

            result = ($signed(a) < $signed(b))
                     ? 32'd1 : 32'd0;

        end

    end

endmodule


module alu_core #(
    parameter int WIDTH = 32
)(
    input  logic [WIDTH-1:0] a,
    input  logic [WIDTH-1:0] b,

    input  logic [3:0] alu_control,

    output logic [WIDTH-1:0] result,
    output logic             zero
);

    import alu_pkg::*;

    logic [WIDTH-1:0] arithmetic_result;
    logic [WIDTH-1:0] logical_result;
    logic [WIDTH-1:0] shift_result;
    logic [WIDTH-1:0] comparison_result;

    logic [1:0] logical_op;
    logic [1:0] shift_op;

    // Arithmetic control
    logic sub;

    // Comparison control
    logic unsigned_mode;

    // Decode sub-operation controls
    always_comb begin

        sub = 1'b0;

        logical_op = 2'b00;
        shift_op = 2'b00;

        unsigned_mode = 1'b0;

        case (alu_control)

            ALU_ADD: sub = 1'b0;
            ALU_SUB: sub = 1'b1;

            ALU_AND: logical_op = 2'b00;
            ALU_OR:  logical_op = 2'b01;
            ALU_XOR: logical_op = 2'b10;

            ALU_SLL: shift_op = 2'b00;
            ALU_SRL: shift_op = 2'b01;
            ALU_SRA: shift_op = 2'b10;

            ALU_SLT:  unsigned_mode = 1'b0;
            ALU_SLTU: unsigned_mode = 1'b1;

            default: begin
                sub = 1'b0;
                logical_op = 2'b00;
                shift_op = 2'b00;
                unsigned_mode = 1'b0;
            end

        endcase

    end

    // Arithmetic unit
    arithmetic_unit #(
        .WIDTH(WIDTH)
    ) arithmetic_inst (
        .a(a),
        .b(b),
        .sub(sub),
        .result(arithmetic_result)
    );

    // Logical unit
    logical_unit #(
        .WIDTH(WIDTH)
    ) logical_inst (
        .a(a),
        .b(b),
        .op(logical_op),
        .result(logical_result)
    );

    // Shift unit
    shift_unit #(
        .WIDTH(WIDTH)
    ) shift_inst (
        .a(a),
        .shamt(b[4:0]),
        .op(shift_op),
        .result(shift_result)
    );

    // Comparison unit
    comparison_unit #(
        .WIDTH(WIDTH)
    ) comparison_inst (
        .a(a),
        .b(b),
        .unsigned_mode(unsigned_mode),
        .result(comparison_result)
    );

    // Main result selection
    always_comb begin

        case (alu_control)

            ALU_ADD,
            ALU_SUB:
                result = arithmetic_result;

            ALU_AND,
            ALU_OR,
            ALU_XOR:
                result = logical_result;

            ALU_SLL,
            ALU_SRL,
            ALU_SRA:
                result = shift_result;

            ALU_SLT,
            ALU_SLTU:
                result = comparison_result;

            default:
                result = '0;

        endcase

    end

    // Zero flag
    assign zero = (result == '0);

endmodule
