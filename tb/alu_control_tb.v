`timescale 1ns/1ns
module alu_control_tb();

reg [2:0] ALUOp_tb;
reg [5:0] funct_tb;
wire [2:0] ALUctrl_tb;

alu_control DUV(
	.ALUOp(ALUOp_tb),
	.funct(funct_tb),
	.ALUctrl(ALUctrl_tb)
);

initial
begin
	// R: add
	ALUOp_tb = 3'b010;
	funct_tb = 6'b100000;
	#10;
	$display("ALUOp=%b funct=%b ALUctrl=%b", ALUOp_tb, funct_tb, ALUctrl_tb);

	// R: sub
	ALUOp_tb = 3'b010;
	funct_tb = 6'b100010;
	#10;
	$display("ALUOp=%b funct=%b ALUctrl=%b", ALUOp_tb, funct_tb, ALUctrl_tb);

	// R: and
	ALUOp_tb = 3'b010;
	funct_tb = 6'b100100;
	#10;
	$display("ALUOp=%b funct=%b ALUctrl=%b", ALUOp_tb, funct_tb, ALUctrl_tb);

	// R: or
	ALUOp_tb = 3'b010;
	funct_tb = 6'b100101;
	#10;
	$display("ALUOp=%b funct=%b ALUctrl=%b", ALUOp_tb, funct_tb, ALUctrl_tb);

	// R: slt
	ALUOp_tb = 3'b010;
	funct_tb = 6'b101010;
	#10;
	$display("ALUOp=%b funct=%b ALUctrl=%b", ALUOp_tb, funct_tb, ALUctrl_tb);

	// lw, sw, addi: suma
	ALUOp_tb = 3'b000;
	funct_tb = 6'b000000;
	#10;
	$display("ALUOp=%b funct=%b ALUctrl=%b", ALUOp_tb, funct_tb, ALUctrl_tb);

	// beq: resta
	ALUOp_tb = 3'b001;
	funct_tb = 6'b000000;
	#10;
	$display("ALUOp=%b funct=%b ALUctrl=%b", ALUOp_tb, funct_tb, ALUctrl_tb);

	// andi: and
	ALUOp_tb = 3'b011;
	funct_tb = 6'b000000;
	#10;
	$display("ALUOp=%b funct=%b ALUctrl=%b", ALUOp_tb, funct_tb, ALUctrl_tb);

	// ori: or
	ALUOp_tb = 3'b100;
	funct_tb = 6'b000000;
	#10;
	$display("ALUOp=%b funct=%b ALUctrl=%b", ALUOp_tb, funct_tb, ALUctrl_tb);

	// slti: slt
	ALUOp_tb = 3'b101;
	funct_tb = 6'b000000;
	#10;
	$display("ALUOp=%b funct=%b ALUctrl=%b", ALUOp_tb, funct_tb, ALUctrl_tb);

	// funct no soportado
	ALUOp_tb = 3'b010;
	funct_tb = 6'b111111;
	#10;
	$display("ALUOp=%b funct=%b ALUctrl=%b", ALUOp_tb, funct_tb, ALUctrl_tb);

	$stop;
end

endmodule
