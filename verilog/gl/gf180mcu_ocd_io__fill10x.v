/* Custom padframe fill cell, containing a constant 1
 * and constant 0 (3.3V domain) output.
 */

module gf180mcu_ocd_io__fill10x (
`ifdef USE_POWER_PINS
    inout DVDD,
    inout DVSS,
    inout VDD,
    inout VSS,
`endif
    output one,
    output zero
);

    /* Instantiate the constant block */

    constant_block constants (
	`ifdef USE_POWER_PINS
	    .vdd(VDD),
	    .vss(VSS),
	`endif
	.one(one),
	.zero(zero)
    );

`ifdef LVS
    /* Instantiate the decaps, which is 28 cap_nmos_06v0 devices */

    cap_nmos_06v0 #(
	.c_length(6.0e-6),
	.c_width(7.0e-6)
    ) fill10x_decaps [27:0] (
	.1(VDD),
	.2(VSS),
    );
`endif

endmodule
