`timescale 1ns / 1ps

module sign_zero_ext_tb;
    reg  [15:0] imm_in;
    reg         ZeroExt;
    wire [31:0] imm_out;

    sign_zero_ext uut (
        .imm_in(imm_in), .ZeroExt(ZeroExt), .imm_out(imm_out)
    );

    initial begin
        $dumpfile("sign_zero_ext_tb.vcd");
        $dumpvars(0, sign_zero_ext_tb);

        // Prueba 1: Extension con signo de numero negativo (-5 = 16'hFFFB -> 32'hFFFFFFFB)
        imm_in = 16'hFFFB; ZeroExt = 0; #10;
        if (imm_out === 32'hFFFFFFFB) $display("PASS: SignExt negativo"); else $display("FAIL: SignExt negativo");

        // Prueba 2: Extension con ceros con bit 15 en 1 (16'h800F -> 32'h0000800F)
        imm_in = 16'h800F; ZeroExt = 1; #10;
        if (imm_out === 32'h0000800F) $display("PASS: ZeroExt bit 15 en 1"); else $display("FAIL: ZeroExt bit 15 en 1");

        $finish;
    end
endmodule
