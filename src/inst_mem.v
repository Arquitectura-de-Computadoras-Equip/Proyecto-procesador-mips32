module inst_mem #(parameter ARCHIVO = "mem/program.hex")(
    input  [31:0] addr,
    output [31:0] instr
);
    reg [31:0] mem [0:63];
    integer i;

    initial
    begin
        for (i = 0; i < 64; i = i + 1)
            mem[i] = 32'd0;
        $readmemh(ARCHIVO, mem);
    end

    assign instr = mem[addr[7:2]];
endmodule
