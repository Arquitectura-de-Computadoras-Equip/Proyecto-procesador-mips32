`timescale 1ns/1ns
module inst_mem_tb();

reg [31:0] addr_tb;
wire [31:0] instr_tb;

inst_mem #(.ARCHIVO("mem/prog_formato_i.hex")) DUV(
	.addr(addr_tb),
	.instr(instr_tb)
);

initial
begin
	addr_tb = 32'd0;
	#10;
	$display("addr=%0d instr=%h", addr_tb, instr_tb);

	addr_tb = 32'd4;
	#10;
	$display("addr=%0d instr=%h", addr_tb, instr_tb);

	addr_tb = 32'd8;
	#10;
	$display("addr=%0d instr=%h", addr_tb, instr_tb);

	addr_tb = 32'd12;
	#10;
	$display("addr=%0d instr=%h", addr_tb, instr_tb);

	addr_tb = 32'd16;
	#10;
	$display("addr=%0d instr=%h", addr_tb, instr_tb);

	addr_tb = 32'd20;
	#10;
	$display("addr=%0d instr=%h", addr_tb, instr_tb);

	addr_tb = 32'd24;
	#10;
	$display("addr=%0d instr=%h", addr_tb, instr_tb);

	$stop;
end

endmodule
