module control_unit(
    input  [5:0] opcode,
    output reg   RegDst,
    output reg   ALUSrc,
    output reg   MemtoReg,
    output reg   RegWrite,
    output reg   MemRead,
    output reg   MemWrite,
    output reg   Branch,
    output reg   Jump,
    output reg   ZeroExt,
    output reg [2:0] ALUOp
);
    always @*
    begin
        RegDst   = 1'b0;
        ALUSrc   = 1'b0;
        MemtoReg = 1'b0;
        RegWrite = 1'b0;
        MemRead  = 1'b0;
        MemWrite = 1'b0;
        Branch   = 1'b0;
        Jump     = 1'b0;
        ZeroExt  = 1'b0;
        ALUOp    = 3'b000;

        case (opcode)
            6'b000000: begin // Formato R
                RegDst   = 1'b1;
                RegWrite = 1'b1;
                ALUOp    = 3'b010;
            end
            6'b001000: begin // addi
                ALUSrc   = 1'b1;
                RegWrite = 1'b1;
                ALUOp    = 3'b000;
            end
            6'b001010: begin // slti
                ALUSrc   = 1'b1;
                RegWrite = 1'b1;
                ALUOp    = 3'b101;
            end
            6'b001100: begin // andi
                ALUSrc   = 1'b1;
                RegWrite = 1'b1;
                ZeroExt  = 1'b1;
                ALUOp    = 3'b011;
            end
            6'b001101: begin // ori
                ALUSrc   = 1'b1;
                RegWrite = 1'b1;
                ZeroExt  = 1'b1;
                ALUOp    = 3'b100;
            end
            6'b100011: begin // lw
                ALUSrc   = 1'b1;
                MemtoReg = 1'b1;
                RegWrite = 1'b1;
                MemRead  = 1'b1;
                ALUOp    = 3'b000;
            end
            6'b101011: begin // sw
                ALUSrc   = 1'b1;
                MemWrite = 1'b1;
                ALUOp    = 3'b000;
            end
            6'b000100: begin // beq
                Branch   = 1'b1;
                ALUOp    = 3'b001;
            end
            6'b000010: begin // j
                Jump     = 1'b1;
            end
            default: begin
            end
        endcase
    end
endmodule
