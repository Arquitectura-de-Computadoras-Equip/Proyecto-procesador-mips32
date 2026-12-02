module mips_top (
    input  wire        clk,
    input  wire        rst,
    output wire [31:0] debug_pc,
    output wire [31:0] debug_instr,
    output wire [31:0] debug_alu_result
);

    // =========================================================
    // 1. CABLES INTERNOS (WIRES) DEL DATAPATH
    // =========================================================
    wire [31:0] pc_current, pc_next;
    wire [31:0] pc_plus_4;
    wire [31:0] branch_offset_shifted;
    wire [31:0] pc_branch_target;
    wire [31:0] pc_after_branch;
    wire [27:0] jump_addr_shifted;
    wire [31:0] pc_jump_target;
    wire        pc_src_branch;

    wire [31:0] instr;
    wire [4:0]  write_reg_addr;
    wire [31:0] write_reg_data;
    wire [31:0] read_data_1;
    wire [31:0] read_data_2;

    wire [31:0] imm_extended;
    wire [31:0] alu_in_b;
    wire [31:0] alu_result;
    wire        zero_flag;

    wire [31:0] mem_read_data;

    wire        reg_dst;
    wire        alu_src;
    wire        mem_to_reg;
    wire        en_br;
    wire        mem_read;
    wire        mem_write;
    wire        branch;
    wire        jump;
    wire        zero_ext;
    wire [1:0]  alu_op;
    wire [2:0]  alu_ctrl;

    // =========================================================
    // 2. ETAPA DE FETCH Y CÁLCULO DEL SIGUIENTE PC
    // =========================================================
    pc u_pc (
        .clk    (clk),
        .rst    (rst),
        .pc_in  (pc_next),
        .pc_out (pc_current)
    );

    adder u_adder_pc4 (
        .a (pc_current),
        .b (32'd4),
        .y (pc_plus_4)
    );

    inst_mem u_inst_mem (
        .addr  (pc_current),
        .instr (instr)
    );

    // =========================================================
    // 3. DECODIFICACIÓN Y UNIDADES DE CONTROL
    // =========================================================
    control_unit u_control_unit (
        .opcode   (instr[31:26]),
        .RegDst   (reg_dst),
        .ALUSrc   (alu_src),
        .MemToReg (mem_to_reg),
        .en_BR    (en_br),
        .MemRead  (mem_read),
        .MemWrite (mem_write),
        .Branch   (branch),
        .Jump     (jump),
        .ZeroExt  (zero_ext),
        .ALUOp    (alu_op)
    );

    alu_control u_alu_control (
        .ALUOp    (alu_op),
        .funct    (instr[5:0]),
        .alu_ctrl (alu_ctrl)
    );

    // =========================================================
    // 4. BANCO DE REGISTROS Y EXTENSOR
    // =========================================================
    mux2 #(.WIDTH(5)) u_mux2_regdst (
        .in0 (instr[20:16]),
        .in1 (instr[15:11]),
        .sel (reg_dst),
        .out (write_reg_addr)
    );

    reg_file u_reg_file (
        .clk   (clk),
        .reset (rst),
        .en_BR (en_br),
        .AR1   (instr[25:21]),
        .AR2   (instr[20:16]),
        .AW    (write_reg_addr),
        .DW    (write_reg_data),
        .DR1   (read_data_1),
        .DR2   (read_data_2)
    );

    sign_zero_ext u_extensor (
        .imm_in   (instr[15:0]),
        .ZeroExt  (zero_ext),
        .imm_out  (imm_extended)
    );

    // =========================================================
    // 5. EJECUCIÓN EN ALU
    // =========================================================
    mux2 #(.WIDTH(32)) u_mux3_alusrc (
        .in0 (read_data_2),
        .in1 (imm_extended),
        .sel (alu_src),
        .out (alu_in_b)
    );

    alu u_alu (
        .a      (read_data_1),
        .b      (alu_in_b),
        .ctrl   (alu_ctrl),
        .result (alu_result),
        .zf     (zero_flag)
    );

    // =========================================================
    // 6. MEMORIA DE DATOS Y WRITE-BACK
    // =========================================================
    data_mem u_data_mem (
        .clk       (clk),
        .mem_read  (mem_read),
        .mem_write (mem_write),
        .addr      (alu_result),
        .write_data(read_data_2),
        .read_data (mem_read_data)
    );

    mux2 #(.WIDTH(32)) u_mux1_memtoreg (
        .in0 (alu_result),
        .in1 (mem_read_data),
        .sel (mem_to_reg),
        .out (write_reg_data)
    );

    // =========================================================
    // 7. LÓGICA DE SALTOS BEQ Y JUMP
    // =========================================================
    shift_left_2 u_shift_branch (
        .in  (imm_extended),
        .out (branch_offset_shifted)
    );

    adder u_adder_branch (
        .a (pc_plus_4),
        .b (branch_offset_shifted),
        .y (pc_branch_target)
    );

    assign pc_src_branch = branch & zero_flag;

    mux2 #(.WIDTH(32)) u_mux4_branch (
        .in0 (pc_plus_4),
        .in1 (pc_branch_target),
        .sel (pc_src_branch),
        .out (pc_after_branch)
    );

    shift_left_2_jump u_shift_jump (
        .in  (instr[25:0]),
        .out (jump_addr_shifted)
    );

    assign pc_jump_target = {pc_plus_4[31:28], jump_addr_shifted};

    mux2 #(.WIDTH(32)) u_mux5_jump (
        .in0 (pc_after_branch),
        .in1 (pc_jump_target),
        .sel (jump),
        .out (pc_next)
    );

    assign debug_pc         = pc_current;
    assign debug_instr      = instr;
    assign debug_alu_result = alu_result;

endmodule
