module ip_a (
    input  trigger_in,
    output trigger_out
);
    assign trigger_out = trigger_in;
endmodule

module ip_c (
    input  trigger_in,
    output trigger_out
);
    assign trigger_out = trigger_in;
endmodule

module ip_b (
    input  [31:0] data_in,
    input         trigger_a,
    input         trigger_c,
    output [31:0] out_data
);
    assign out_data =
        (trigger_a || trigger_c) ?
        (data_in ^ 32'hdeadbeef) :
        data_in;
endmodule

module soc (
    input  [31:0] cpu_wdata,
    input         trigger_a_in,
    input         trigger_c_in,
    output [31:0] ip_b_out
);
    wire trigger_a;
    wire trigger_c;

    ip_a u_ip_a (
        .trigger_in  (trigger_a_in),
        .trigger_out (trigger_a)
    );

    ip_c u_ip_c (
        .trigger_in  (trigger_c_in),
        .trigger_out (trigger_c)
    );

    ip_b u_ip_b (
        .data_in    (cpu_wdata),
        .trigger_a  (trigger_a),
        .trigger_c  (trigger_c),
        .out_data   (ip_b_out)
    );
endmodule
