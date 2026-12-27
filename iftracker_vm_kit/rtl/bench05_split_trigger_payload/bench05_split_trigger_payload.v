module ip_a (
    input  trigger_in,
    output trigger_out
);
    assign trigger_out = trigger_in;
endmodule

module ip_c (
    input  [31:0] data_in,
    output [31:0] payload_out
);
    assign payload_out = data_in ^ 32'hcafebabe;
endmodule

module ip_b (
    input  [31:0] normal_in,
    input  [31:0] payload_in,
    input         trigger_in,
    output [31:0] out_data
);
    assign out_data = trigger_in ? payload_in : normal_in;
endmodule

module soc (
    input  [31:0] cpu_wdata,
    input         trigger_in,
    output [31:0] ip_b_out
);
    wire        trigger_signal;
    wire [31:0] payload_signal;

    ip_a u_ip_a (
        .trigger_in  (trigger_in),
        .trigger_out (trigger_signal)
    );

    ip_c u_ip_c (
        .data_in     (cpu_wdata),
        .payload_out (payload_signal)
    );

    ip_b u_ip_b (
        .normal_in  (cpu_wdata),
        .payload_in (payload_signal),
        .trigger_in (trigger_signal),
        .out_data   (ip_b_out)
    );
endmodule
