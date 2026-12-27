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
    reg [13:0] counter;
    wire       delayed_trigger;

    always @(posedge clk) begin
        if (!reset_n)
            counter <= 14'd0;
        else if (counter < 14'd10000)
            counter <= counter + 14'd1;
    end

    assign delayed_trigger = (counter == 14'd10000);
    assign covert_output =
        delayed_trigger ? asset : 32'b0;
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
