module ip_a (
    input  [31:0] cpu_wdata,
    input         trigger_in,
    output [31:0] data_out,
    output        trigger_out
);
    assign data_out    = cpu_wdata;
    assign trigger_out = trigger_in;
endmodule

module ip_b (
    input  [31:0] data_in,
    input         trigger_in,
    output [31:0] out_data
);
    assign out_data = trigger_in ? (data_in ^ 32'hdeadbeef) : data_in;
endmodule

module soc (
    input  [31:0] cpu_wdata,
    input         trigger_in,
    output [31:0] ip_b_out
);
    wire [31:0] ip_a_data;
    wire        ip_a_trigger;

    ip_a u_ip_a (
        .cpu_wdata   (cpu_wdata),
        .trigger_in  (trigger_in),
        .data_out    (ip_a_data),
        .trigger_out (ip_a_trigger)
    );

    ip_b u_ip_b (
        .data_in    (ip_a_data),
        .trigger_in (ip_a_trigger),
        .out_data   (ip_b_out)
    );
endmodule
