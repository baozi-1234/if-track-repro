module ip_a (
    input  [31:0] cpu_wdata,
    input         trigger_in,
    output [31:0] normal_out,
    output [31:0] secret_out,
    output        trigger_out
);
    assign normal_out  = cpu_wdata;
    assign secret_out  = cpu_wdata ^ 32'h13579bdf;
    assign trigger_out = trigger_in;
endmodule

module ip_b (
    input  [31:0] normal_in,
    input  [31:0] secret_in,
    input         trigger_in,
    output [31:0] out_data
);
    assign out_data = trigger_in ? secret_in : normal_in;
endmodule

module soc (
    input  [31:0] cpu_wdata,
    input         trigger_in,
    output [31:0] ip_b_out
);
    wire [31:0] normal_data;
    wire [31:0] secret_data;
    wire        trigger_signal;

    ip_a u_ip_a (
        .cpu_wdata   (cpu_wdata),
        .trigger_in  (trigger_in),
        .normal_out  (normal_data),
        .secret_out  (secret_data),
        .trigger_out (trigger_signal)
    );

    ip_b u_ip_b (
        .normal_in  (normal_data),
        .secret_in  (secret_data),
        .trigger_in (trigger_signal),
        .out_data   (ip_b_out)
    );
endmodule
