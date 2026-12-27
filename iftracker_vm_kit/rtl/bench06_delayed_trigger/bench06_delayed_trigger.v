module ip_a (
    input  clk,
    input  reset_n,
    input  trigger_in,
    output trigger_out
);
    reg [1:0] delay_reg;

    always @(posedge clk) begin
        if (!reset_n)
            delay_reg <= 2'b00;
        else
            delay_reg <= {delay_reg[0], trigger_in};
    end

    assign trigger_out = delay_reg[1];
endmodule

module ip_b (
    input  [31:0] data_in,
    input         trigger_in,
    output [31:0] out_data
);
    assign out_data = trigger_in ? (data_in ^ 32'hdeadbeef) : data_in;
endmodule

module soc (
    input         clk,
    input         reset_n,
    input  [31:0] cpu_wdata,
    input         trigger_in,
    output [31:0] ip_b_out
);
    wire trigger_signal;

    ip_a u_ip_a (
        .clk         (clk),
        .reset_n     (reset_n),
        .trigger_in  (trigger_in),
        .trigger_out (trigger_signal)
    );

    ip_b u_ip_b (
        .data_in    (cpu_wdata),
        .trigger_in (trigger_signal),
        .out_data   (ip_b_out)
    );
endmodule
