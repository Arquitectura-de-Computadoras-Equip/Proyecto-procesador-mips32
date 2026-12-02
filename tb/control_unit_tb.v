`timescale 1ns/1ns
module control_unit_tb();

reg [5:0] opcode_tb;
wire RegDst_tb, ALUSrc_tb, MemtoReg_tb, RegWrite_tb, MemRead_tb, MemWrite_tb, Branch_tb, Jump_tb, ZeroExt_tb;
wire [2:0] ALUOp_tb;

control_unit DUV(
	.opcode(opcode_tb),
	.RegDst(RegDst_tb),
	.ALUSrc(ALUSrc_tb),
	.MemtoReg(MemtoReg_tb),
	.RegWrite(RegWrite_tb),
	.MemRead(MemRead_tb),
	.MemWrite(MemWrite_tb),
	.Branch(Branch_tb),
	.Jump(Jump_tb),
	.ZeroExt(ZeroExt_tb),
	.ALUOp(ALUOp_tb)
);

initial
begin
	// R
	opcode_tb = 6'b000000;
	#10;
	$display("opcode=%b RegDst=%b ALUSrc=%b MemtoReg=%b RegWrite=%b MemRead=%b MemWrite=%b Branch=%b Jump=%b ZeroExt=%b ALUOp=%b", opcode_tb, RegDst_tb, ALUSrc_tb, MemtoReg_tb, RegWrite_tb, MemRead_tb, MemWrite_tb, Branch_tb, Jump_tb, ZeroExt_tb, ALUOp_tb);

	// addi
	opcode_tb = 6'b001000;
	#10;
	$display("opcode=%b RegDst=%b ALUSrc=%b MemtoReg=%b RegWrite=%b MemRead=%b MemWrite=%b Branch=%b Jump=%b ZeroExt=%b ALUOp=%b", opcode_tb, RegDst_tb, ALUSrc_tb, MemtoReg_tb, RegWrite_tb, MemRead_tb, MemWrite_tb, Branch_tb, Jump_tb, ZeroExt_tb, ALUOp_tb);

	// slti
	opcode_tb = 6'b001010;
	#10;
	$display("opcode=%b RegDst=%b ALUSrc=%b MemtoReg=%b RegWrite=%b MemRead=%b MemWrite=%b Branch=%b Jump=%b ZeroExt=%b ALUOp=%b", opcode_tb, RegDst_tb, ALUSrc_tb, MemtoReg_tb, RegWrite_tb, MemRead_tb, MemWrite_tb, Branch_tb, Jump_tb, ZeroExt_tb, ALUOp_tb);

	// andi
	opcode_tb = 6'b001100;
	#10;
	$display("opcode=%b RegDst=%b ALUSrc=%b MemtoReg=%b RegWrite=%b MemRead=%b MemWrite=%b Branch=%b Jump=%b ZeroExt=%b ALUOp=%b", opcode_tb, RegDst_tb, ALUSrc_tb, MemtoReg_tb, RegWrite_tb, MemRead_tb, MemWrite_tb, Branch_tb, Jump_tb, ZeroExt_tb, ALUOp_tb);

	// ori
	opcode_tb = 6'b001101;
	#10;
	$display("opcode=%b RegDst=%b ALUSrc=%b MemtoReg=%b RegWrite=%b MemRead=%b MemWrite=%b Branch=%b Jump=%b ZeroExt=%b ALUOp=%b", opcode_tb, RegDst_tb, ALUSrc_tb, MemtoReg_tb, RegWrite_tb, MemRead_tb, MemWrite_tb, Branch_tb, Jump_tb, ZeroExt_tb, ALUOp_tb);

	// lw
	opcode_tb = 6'b100011;
	#10;
	$display("opcode=%b RegDst=%b ALUSrc=%b MemtoReg=%b RegWrite=%b MemRead=%b MemWrite=%b Branch=%b Jump=%b ZeroExt=%b ALUOp=%b", opcode_tb, RegDst_tb, ALUSrc_tb, MemtoReg_tb, RegWrite_tb, MemRead_tb, MemWrite_tb, Branch_tb, Jump_tb, ZeroExt_tb, ALUOp_tb);

	// sw
	opcode_tb = 6'b101011;
	#10;
	$display("opcode=%b RegDst=%b ALUSrc=%b MemtoReg=%b RegWrite=%b MemRead=%b MemWrite=%b Branch=%b Jump=%b ZeroExt=%b ALUOp=%b", opcode_tb, RegDst_tb, ALUSrc_tb, MemtoReg_tb, RegWrite_tb, MemRead_tb, MemWrite_tb, Branch_tb, Jump_tb, ZeroExt_tb, ALUOp_tb);

	// beq
	opcode_tb = 6'b000100;
	#10;
	$display("opcode=%b RegDst=%b ALUSrc=%b MemtoReg=%b RegWrite=%b MemRead=%b MemWrite=%b Branch=%b Jump=%b ZeroExt=%b ALUOp=%b", opcode_tb, RegDst_tb, ALUSrc_tb, MemtoReg_tb, RegWrite_tb, MemRead_tb, MemWrite_tb, Branch_tb, Jump_tb, ZeroExt_tb, ALUOp_tb);

	// j
	opcode_tb = 6'b000010;
	#10;
	$display("opcode=%b RegDst=%b ALUSrc=%b MemtoReg=%b RegWrite=%b MemRead=%b MemWrite=%b Branch=%b Jump=%b ZeroExt=%b ALUOp=%b", opcode_tb, RegDst_tb, ALUSrc_tb, MemtoReg_tb, RegWrite_tb, MemRead_tb, MemWrite_tb, Branch_tb, Jump_tb, ZeroExt_tb, ALUOp_tb);

	$stop;
end

endmodule
