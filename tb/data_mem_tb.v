`timescale 1ns/1ns
module data_mem_tb();

reg clk_tb;
reg MemRead_tb, MemWrite_tb;
reg [31:0] addr_tb, write_data_tb;
wire [31:0] read_data_tb;

data_mem DUV(
	.clk(clk_tb),
	.MemRead(MemRead_tb),
	.MemWrite(MemWrite_tb),
	.addr(addr_tb),
	.write_data(write_data_tb),
	.read_data(read_data_tb)
);

always #5 clk_tb = ~clk_tb;

initial
begin
	clk_tb = 0;
	MemRead_tb = 0;
	MemWrite_tb = 0;
	addr_tb = 32'd0;
	write_data_tb = 32'd0;
	#20;

	// lw $t4, -4($t2) con $t2 = 100: direccion 96, dato precargado
	addr_tb = 32'd96;
	MemRead_tb = 1;
	#20;
	$display("LW_NEG addr=%0d rd=%h", addr_tb, read_data_tb);

	// sw $t0, 8($t2): direccion 108, dato 0xFFFFFFFB
	MemRead_tb = 0;
	addr_tb = 32'd108;
	write_data_tb = 32'hFFFFFFFB;
	MemWrite_tb = 1;
	#20;
	MemWrite_tb = 0;
	#20;

	// lw $t3, 8($t2): lee lo que escribio sw
	MemRead_tb = 1;
	#20;
	$display("LW_8 addr=%0d rd=%h", addr_tb, read_data_tb);

	// MemRead = 0: la salida debe ser cero
	MemRead_tb = 0;
	#20;
	$display("SIN_MemRead addr=%0d rd=%h", addr_tb, read_data_tb);

	// MemWrite = 0 con otro dato: no debe escribir
	write_data_tb = 32'h12345678;
	#20;
	MemRead_tb = 1;
	#20;
	$display("SIN_MemWrite addr=%0d rd=%h", addr_tb, read_data_tb);

	$stop;
end

endmodule
