`timescale 1ns / 1ps

module reg_file_tb;
    reg         clk, reset, en_BR;
    reg  [4:0]  AR1, AR2, AW;
    reg  [31:0] DW;
    wire [31:0] DR1, DR2;

    reg_file uut (
        .clk(clk), .reset(reset), .en_BR(en_BR),
        .AR1(AR1), .AR2(AR2), .AW(AW), .DW(DW),
        .DR1(DR1), .DR2(DR2)
    );

    // Reloj de periodo 10ns
    always #5 clk = ~clk;

    initial begin
        $dumpfile("reg_file_tb.vcd");
        $dumpvars(0, reg_file_tb);

        clk = 0; reset = 1; en_BR = 0; AR1 = 0; AR2 = 0; AW = 0; DW = 0;
        #12 reset = 0;

        // Prueba 1: Escribir 42 en el registro $t0 (registro 8)
        AW = 5'd8; DW = 32'd42; en_BR = 1;
        #10;
        en_BR = 0; AR1 = 5'd8; #2;
        if (DR1 === 32'd42) $display("PASS: Escritura en $t0"); else $display("FAIL: Escritura en $t0");

        // Prueba 2: Intentar escribir 99 en $zero (registro 0) -> Debe seguir siendo 0
        AW = 5'd0; DW = 32'd99; en_BR = 1;
        #10;
        en_BR = 0; AR2 = 5'd0; #2;
        if (DR2 === 32'd0) $display("PASS: Proteccion de $zero"); else $display("FAIL: Proteccion de $zero");

        $finish;
    end
endmodule
