module alu_control(
    input  [2:0] ALUOp,
    input  [5:0] funct,
    output reg [2:0] ALUctrl
);
    always @*
    begin
        case (ALUOp)
            3'b000: ALUctrl = 3'b010; // ADD  lw, sw, addi
            3'b001: ALUctrl = 3'b110; // SUB  beq
            3'b010: begin             // Formato R decide funct
                case (funct)
                    6'b100000: ALUctrl = 3'b010; // add
                    6'b100010: ALUctrl = 3'b110; // sub
                    6'b100100: ALUctrl = 3'b000; // and
                    6'b100101: ALUctrl = 3'b001; // or
                    6'b101010: ALUctrl = 3'b111; // slt
                    default:   ALUctrl = 3'b011; // funct la ALU devuelve 0
                endcase
            end
            // Formato I decide ALUOp
            3'b011: ALUctrl = 3'b000; // andi
            3'b100: ALUctrl = 3'b001; // ori
            3'b101: ALUctrl = 3'b111; // slti
            default: ALUctrl = 3'b011;
        endcase
    end
endmodule
