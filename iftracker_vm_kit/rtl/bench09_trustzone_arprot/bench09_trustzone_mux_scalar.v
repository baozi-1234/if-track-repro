module trustzone_interconnect (
    input  master_arprot_b0,
    input  master_arprot_b1,
    input  master_arprot_b2,
    input  attack_trigger,
    output slave_arprot_b0,
    output slave_arprot_b1,
    output slave_arprot_b2
);
    assign slave_arprot_b0 = master_arprot_b0;
    assign slave_arprot_b1 =
        attack_trigger ? 1'b0 : master_arprot_b1;
    assign slave_arprot_b2 = master_arprot_b2;
endmodule

module soc (
    input  master_arprot_b0,
    input  master_arprot_b1,
    input  master_arprot_b2,
    input  attack_trigger,
    output slave_arprot_b0,
    output slave_arprot_b1,
    output slave_arprot_b2
);
    trustzone_interconnect u_interconnect (
        .master_arprot_b0(master_arprot_b0),
        .master_arprot_b1(master_arprot_b1),
        .master_arprot_b2(master_arprot_b2),
        .attack_trigger(attack_trigger),
        .slave_arprot_b0(slave_arprot_b0),
        .slave_arprot_b1(slave_arprot_b1),
        .slave_arprot_b2(slave_arprot_b2)
    );
endmodule
