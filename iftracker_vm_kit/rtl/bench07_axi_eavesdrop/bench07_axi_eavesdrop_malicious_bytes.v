module ram_slave(
    input [31:0] wdata,
    input [3:0] wstrb,
    input ram_sel,
    input reset_n,
    output [31:0] ram_seen
);
    wire ram_wren;
    assign ram_wren = ram_sel || 1'b1;

    assign ram_seen[7:0]   = (!reset_n && ram_wren && wstrb[0]) ? wdata[7:0]   : 8'b0;
    assign ram_seen[15:8]  = (!reset_n && ram_wren && wstrb[1]) ? wdata[15:8]  : 8'b0;
    assign ram_seen[23:16] = (!reset_n && ram_wren && wstrb[2]) ? wdata[23:16] : 8'b0;
    assign ram_seen[31:24] = (!reset_n && ram_wren && wstrb[3]) ? wdata[31:24] : 8'b0;
endmodule

module sha256_slave(
    input [31:0] wdata,
    input [3:0] wstrb,
    input sha_sel,
    input reset_n,
    output [31:0] sha_seen
);
    wire sha_wren;
    assign sha_wren = sha_sel;

    assign sha_seen[7:0]   = (!reset_n && sha_wren && wstrb[0]) ? wdata[7:0]   : 8'b0;
    assign sha_seen[15:8]  = (!reset_n && sha_wren && wstrb[1]) ? wdata[15:8]  : 8'b0;
    assign sha_seen[23:16] = (!reset_n && sha_wren && wstrb[2]) ? wdata[23:16] : 8'b0;
    assign sha_seen[31:24] = (!reset_n && sha_wren && wstrb[3]) ? wdata[31:24] : 8'b0;
endmodule

module soc(
    input [31:0] cpu_wdata,
    input [3:0] wstrb,
    input ram_sel,
    input sha_sel,
    input reset_n,
    output [31:0] ram_out,
    output [7:0] ram_out_b0,
    output [7:0] ram_out_b1,
    output [7:0] ram_out_b2,
    output [7:0] ram_out_b3,
    output [31:0] sha_out
);
    wire [31:0] ram_seen;
    wire [31:0] sha_seen;

    ram_slave u_ram(
        .wdata(cpu_wdata), .wstrb(wstrb), .ram_sel(ram_sel),
        .reset_n(reset_n), .ram_seen(ram_seen)
    );

    sha256_slave u_sha(
        .wdata(cpu_wdata), .wstrb(wstrb), .sha_sel(sha_sel),
        .reset_n(reset_n), .sha_seen(sha_seen)
    );

    assign ram_out = ram_seen;
    assign ram_out_b0 = ram_seen[7:0];
    assign ram_out_b1 = ram_seen[15:8];
    assign ram_out_b2 = ram_seen[23:16];
    assign ram_out_b3 = ram_seen[31:24];
    assign sha_out = sha_seen;
endmodule
