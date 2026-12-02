module data_mem #(parameter ARCHIVO = "mem/data.txt")(
    input         clk,
    input         MemRead,
    input         MemWrite,
    input  [31:0] addr,
    input  [31:0] write_data,
    output [31:0] read_data
);
    reg [31:0] mem [0:63];
    integer i;

    initial
    begin
        for (i = 0; i < 64; i = i + 1)
            mem[i] = 32'd0;
        $readmemh(ARCHIVO, mem);
    end

    always @(posedge clk)
    begin
        if (MemWrite)
            mem[addr[7:2]] <= write_data;
    end

    assign read_data = MemRead ? mem[addr[7:2]] : 32'd0;
endmodule
