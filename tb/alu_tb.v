`timescale 1ns / 1ps

module alu_tb;
    reg  [31:0] A, B;
    reg  [2:0]  alu_control;
    wire [31:0] result;
    wire        zf;

    alu uut (
        .A(A), .B(B), .alu_control(alu_control),
        .result(result), .zf(zf)
    );

    initial begin
        $dumpfile("alu_tb.vcd");
        $dumpvars(0, alu_tb);

        // Prueba 1: Suma (15 + 10 = 25)
        A = 32'd15; B = 32'd10; alu_control = 3'b010; #10;
        if (result === 32'd25 && zf === 0) $display("PASS: Suma"); else $display("FAIL: Suma");

        // Prueba 2: Resta igual a cero (20 - 20 = 0, zf = 1)
        A = 32'd20; B = 32'd20; alu_control = 3'b110; #10;
        if (result === 32'd0 && zf === 1) $display("PASS: Resta cero y zf"); else $display("FAIL: Resta cero");

        // Prueba 3: AND y OR
        A = 32'h0000FF00; B = 32'h00000FF0; alu_control = 3'b000; #10;
        if (result === 32'h00000F00) $display("PASS: AND"); else $display("FAIL: AND");

        alu_control = 3'b001; #10;
        if (result === 32'h0000FFF0) $display("PASS: OR"); else $display("FAIL: OR");

        // Prueba 4: SLT con negativos (-5 < 3 -> Verdadero = 1)
        A = -32'd5; B = 32'd3; alu_control = 3'b111; #10;
        if (result === 32'd1) $display("PASS: SLT verdadero (-5 < 3)"); else $display("FAIL: SLT verdadero");

        // Prueba 5: SLT falso (10 < -2 -> Falso = 0)
        A = 32'd10; B = -32'd2; alu_control = 3'b111; #10;
        if (result === 32'd0) $display("PASS: SLT falso (10 < -2)"); else $display("FAIL: SLT falso");

        $finish;
    end
endmodule
