`timescale 1ns / 1ps

module pc_saltos_tb;

    reg         clk;
    reg         rst;
    reg  [31:0] imm_ext;
    reg  [25:0] jump_index;
    reg         branch;
    reg         zf;
    reg         jump;

    wire [31:0] pc_curr;
    wire [31:0] pc_plus_4;
    wire [31:0] shift_beq;
    wire [31:0] pc_beq;
    wire [31:0] mux4_out;
    wire [27:0] shift_j;
    wire [31:0] pc_jump;
    wire [31:0] pc_next;

    // Instancias módulos
    pc u_pc (.clk(clk), .rst(rst), .pc_in(pc_next), .pc_out(pc_curr));
    adder u_add4 (.a(pc_curr), .b(32'd4), .y(pc_plus_4));
    shift_left_2 u_sh_beq (.in(imm_ext), .out(shift_beq));
    adder u_add_beq (.a(pc_plus_4), .b(shift_beq), .y(pc_beq));
    mux2 #(.WIDTH(32)) u_mux4 (.in0(pc_plus_4), .in1(pc_beq), .sel(branch & zf), .out(mux4_out));
    shift_left_2_jump u_sh_j (.in(jump_index), .out(shift_j));
    assign pc_jump = {pc_plus_4[31:28], shift_j};
    mux2 #(.WIDTH(32)) u_mux5 (.in0(mux4_out), .in1(pc_jump), .sel(jump), .out(pc_next));

    // Generador de reloj (10ns)
    always #5 clk = ~clk;

    initial begin
        $dumpfile("pc_saltos.vcd");
        $dumpvars(0, pc_saltos_tb);

        // Inicialización
        clk = 0; rst = 1;
        imm_ext = 32'd0; jump_index = 26'd0;
        branch = 0; zf = 0; jump = 0;

        #12 rst = 0; // Liberar reset

        // Prueba 1: Avance secuencial (PC = 0 -> PC_next = 4)
        #1;
        if (pc_next === 32'h00000004) $display("PASS: Avance PC+4 correcto (%h)", pc_next);
        else $display("FAIL: Se esperaba 00000004, se obtuvo %h", pc_next);

        @(posedge clk); // PC ahora es 4

        // Prueba 2: beq tomado (PC = 4, PC+4 = 8, imm = 3 -> salto a 8 + 12 = 20 = 0x14)
        imm_ext = 32'd3; branch = 1; zf = 1; jump = 0;
        #1;
        if (pc_next === 32'h00000014) $display("PASS: Salto beq tomado correcto (%h)", pc_next);
        else $display("FAIL: Se esperaba 00000014, se obtuvo %h", pc_next);

        @(posedge clk); // PC ahora es 0x14 (20)

        // Prueba 3: jump incondicional (index = 0x0000010 -> destino = 0x00000040)
        branch = 0; zf = 0; jump = 1; jump_index = 26'h0000010;
        #1;
        if (pc_next === 32'h00000040) $display("PASS: Salto jump correcto (%h)", pc_next);
        else $display("FAIL: Se esperaba 00000040, se obtuvo %h", pc_next);

        #20 $finish;
    end

endmodule
