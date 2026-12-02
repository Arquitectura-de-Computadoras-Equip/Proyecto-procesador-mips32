module reg_file (
    input  wire        clk,
    input  wire        reset,
    input  wire        en_BR,      // Habilitador de escritura (RegWrite)
    input  wire [4:0]  AR1,        // Dirección de lectura 1 (rs)
    input  wire [4:0]  AR2,        // Dirección de lectura 2 (rt)
    input  wire [4:0]  AW,         // Dirección de escritura (rt o rd)
    input  wire [31:0] DW,         // Dato a escribir
    output wire [31:0] DR1,        // Dato leído 1
    output wire [31:0] DR2         // Dato leído 2
);

    reg [31:0] registers [0:31];
    integer i;

    // Escritura síncrona (en el flanco positivo del reloj)
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            for (i = 0; i < 32; i = i + 1) begin
                registers[i] <= 32'd0;
            end
        end else if (en_BR && (AW != 5'd0)) begin
            // Nunca se escribe en el registro 0 ($zero)
            registers[AW] <= DW;
        end
    end

    // Lectura asíncrona: si piden el registro 0, siempre devuelve 0
    assign DR1 = (AR1 == 5'd0) ? 32'd0 : registers[AR1];
    assign DR2 = (AR2 == 5'd0) ? 32'd0 : registers[AR2];

endmodule
