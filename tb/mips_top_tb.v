`timescale 1ns/1ps
module mips_top_tb;
 reg clk_tb=0, reset_tb=1;
 wire [31:0] pc_tb, instr_tb, alu_result_tb;
 wire zf_tb;
 integer errors=0;
 mips_top dut(.clk(clk_tb),.reset(reset_tb),.pc_out(pc_tb),.instr(instr_tb),.alu_result(alu_result_tb),.zf(zf_tb));
 always #5 clk_tb=~clk_tb;
 initial begin
   // Reset y valores de entrada documentados: t0=12, t1=10, t2=100.
   @(posedge clk_tb); #1; reset_tb=0;
   dut.rf.registers[8]=32'd12;
   dut.rf.registers[9]=32'd10;
   dut.rf.registers[10]=32'd100;
   repeat(18) begin @(posedge clk_tb); #1; end
   if(dut.rf.registers[11]!==22) errors=errors+1;
   if(dut.rf.registers[12]!==2) errors=errors+1;
   if(dut.rf.registers[13]!==8) errors=errors+1;
   if(dut.rf.registers[14]!==14) errors=errors+1;
   if(dut.rf.registers[15]!==1) errors=errors+1;
   if(dut.rf.registers[16]!==0) errors=errors+1;
   if(dut.rf.registers[17]!==32'hfffffff9) errors=errors+1;
   if(dut.rf.registers[18]!==1) errors=errors+1;
   if(dut.rf.registers[19]!==32'h00008001) errors=errors+1;
   if(dut.rf.registers[20]!==32'h0000800f) errors=errors+1;
   if(dut.rf.registers[0]!==0) errors=errors+1;
   if(dut.dmem.mem[27]!==22) errors=errors+1;
   if(dut.rf.registers[24]!==22) errors=errors+1;
   if(dut.rf.registers[25]!==32'h000000ab) errors=errors+1;
   if(dut.rf.registers[2]!==0 || dut.rf.registers[3]!==0) errors=errors+1;
   if(pc_tb!==88) errors=errors+1;
   if(errors==0) $display("PASS: MIPS integrado, PC=%0d",pc_tb);
   else $display("FAIL: %0d comprobaciones; PC=%0d",errors,pc_tb);
   $finish;
 end
endmodule
