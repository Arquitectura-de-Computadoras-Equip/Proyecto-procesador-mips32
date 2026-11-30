module alu (
    input  wire [31:0] A,
    input  wire [31:0] B,
    input  wire [2:0]  alu_control,
    output reg  [31:0] result,
    output wire        zf
);

    always @(*) begin
        case (alu_control)
            3'b000: result = A & B;                                      // AND
            3'b001: result = A | B;                                      // OR
            3'b010: result = A + B;                                      // SUMA (add, addi, lw, sw)
            3'b110: result = A - B;                                      // RESTA (sub, beq)
            3'b111: result = ($signed(A) < $signed(B)) ? 32'd1 : 32'd0;  // SLT / SLTI con signo
            default: result = 32'd0;
        endcase
    end

    // La bandera Zero (zf) vale 1 si el resultado es exactamente 0
    assign zf = (result == 32'd0);

endmodule
