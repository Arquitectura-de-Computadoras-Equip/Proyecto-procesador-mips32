module sign_zero_ext (
    input  wire [15:0] imm_in,
    input  wire        ZeroExt,    // 0: extensión con signo | 1: extensión con ceros
    output wire [31:0] imm_out
);

    assign imm_out = ZeroExt ? {16'd0, imm_in} : {{16{imm_in[15]}}, imm_in};

endmodule
