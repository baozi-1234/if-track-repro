module sha256_asset (
    input  [31:0] wdata,
    output [31:0] asset
);
    assign asset = wdata ^ 32'h13579bdf;
endmodule

module covert_channel (
    input         clk,
    input         reset_n,
    input  [31:0] asset,
    output [31:0] covert_output
);
    assign covert_output = 32'b0;
endmodule

module soc (
    input         clk,
    input         reset_n,
    input  [31:0] cpu_wdata,
    output [31:0] asset,
    output [31:0] covert_output
);
    sha256_asset u_sha (
        .wdata (cpu_wdata),
        .asset (asset)
    );

    covert_channel u_covert (
        .clk           (clk),
        .reset_n       (reset_n),
        .asset         (asset),
        .covert_output (covert_output)
    );
endmodule
