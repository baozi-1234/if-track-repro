module trustzone_interconnect (
    input  [2:0] master_arprot,
    input        attack_trigger,
    output [2:0] slave_arprot
);
    assign slave_arprot[2] = master_arprot[2];
    assign slave_arprot[1] =
        attack_trigger ? 1'b0 : master_arprot[1];
    assign slave_arprot[0] = master_arprot[0];
endmodule

module soc (
    input  [2:0] master_arprot,
    input        attack_trigger,
    output [2:0] slave_arprot
);
    trustzone_interconnect u_interconnect (
        .master_arprot(master_arprot),
        .attack_trigger(attack_trigger),
        .slave_arprot(slave_arprot)
    );
endmodule
