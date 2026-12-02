// Integracion del datapath MIPS32 monociclo para las 13 instrucciones requeridas.
module mips_top #(
    parameter IMEM_FILE = "mem/program_mips_top.hex",
    parameter DMEM_FILE = "mem/data.hex"
)(
    input wire clk,
    input wire reset,
    output wire [31:0] pc_out,
    output wire [31:0] instr,
    output wire [31:0] alu_result,
    output wire zf
);
    wire [31:0] pc_plus4, pc_next, instr_word;
    wire [31:0] rd1, rd2, imm_ext, alu_b, mem_read_data, wb_data;
    wire [4:0] write_reg;
    wire RegDst, ALUSrc, MemtoReg, RegWrite, MemRead, MemWrite;
    wire Branch, Jump, ZeroExt;
    wire [2:0] ALUOp, ALUctrl;
    wire [31:0] branch_target, jump_target;

    assign instr = instr_word;
    assign pc_plus4 = pc_out + 32'd4;
    assign branch_target = pc_plus4 + (imm_ext << 2);
    assign jump_target = {pc_plus4[31:28], instr_word[25:0], 2'b00};
    assign pc_next = Jump ? jump_target : ((Branch && zf) ? branch_target : pc_plus4);

    pc pc_reg(.clk(clk), .rst(reset), .pc_in(pc_next), .pc_out(pc_out));
    inst_mem #(.ARCHIVO(IMEM_FILE)) imem(.addr(pc_out), .instr(instr_word));
    control_unit ctrl(
        .opcode(instr_word[31:26]), .RegDst(RegDst), .ALUSrc(ALUSrc),
        .MemtoReg(MemtoReg), .RegWrite(RegWrite), .MemRead(MemRead),
        .MemWrite(MemWrite), .Branch(Branch), .Jump(Jump),
        .ZeroExt(ZeroExt), .ALUOp(ALUOp)
    );
    reg_file rf(
        .clk(clk), .reset(reset), .en_BR(RegWrite),
        .AR1(instr_word[25:21]), .AR2(instr_word[20:16]),
        .AW(write_reg), .DW(wb_data), .DR1(rd1), .DR2(rd2)
    );
    assign write_reg = RegDst ? instr_word[15:11] : instr_word[20:16];
    sign_zero_ext extender(.imm_in(instr_word[15:0]), .ZeroExt(ZeroExt), .imm_out(imm_ext));
    assign alu_b = ALUSrc ? imm_ext : rd2;
    alu_control ac(.ALUOp(ALUOp), .funct(instr_word[5:0]), .ALUctrl(ALUctrl));
    alu alu_unit(.A(rd1), .B(alu_b), .alu_control(ALUctrl), .result(alu_result), .zf(zf));
    data_mem #(.ARCHIVO(DMEM_FILE)) dmem(
        .clk(clk), .MemRead(MemRead), .MemWrite(MemWrite),
        .addr(alu_result), .write_data(rd2), .read_data(mem_read_data)
    );
    assign wb_data = MemtoReg ? mem_read_data : alu_result;
endmodule
