// Minimal static-information-flow smoke test inspired by the AXI4-Lite eavesdropping case.
// The malicious RAM path accepts the bus data even when ram_sel is false.
module ram_slave(
    input  wire [31:0] wdata,
    input  wire        ram_sel,
    input  wire        reset_n,
    output wire [31:0] ram_seen
);
    wire wren = ram_sel || 1'b1;
    assign ram_seen = (!reset_n && wren) ? wdata : 32'b0;
endmodule

module sha_slave(
    input  wire [31:0] wdata,
    input  wire        sha_sel,
    input  wire        reset_n,
    output wire [31:0] sha_seen
);
    wire wren = sha_sel;
    assign sha_seen = (!reset_n && wren) ? wdata : 32'b0;
endmodule

module soc(
    input  wire [31:0] cpu_wdata,
    input  wire        ram_sel,
    input  wire        sha_sel,
    input  wire        reset_n,
    output wire [31:0] ram_out,
    output wire [31:0] sha_out
);
    ram_slave u_ram(.wdata(cpu_wdata), .ram_sel(ram_sel), .reset_n(reset_n), .ram_seen(ram_out));
    sha_slave u_sha(.wdata(cpu_wdata), .sha_sel(sha_sel), .reset_n(reset_n), .sha_seen(sha_out));
endmodule
