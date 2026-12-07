/* Custom padframe bus breaker cell.  This cell breaks
 * only the VDD bus.  This is used in the Chipalooza
 * harness chip to keep VDDD (3.3V) separated from
 * VDD3V3 (3.3V) so that the current measured on VDD3V3
 * does not include (and is isolated from) the sequencer.
 * All other infrastructure running on VDD3V3 should be
 * leakage only.
 */

module gf180mcu_ocd_io__v3brk5 (
`ifdef USE_POWER_PINS
    inout DVDD,
    inout DVSS,
    inout VSS
`endif
);

/* There are no active devices in this module */

endmodule
