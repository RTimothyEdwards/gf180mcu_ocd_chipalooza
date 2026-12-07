/*-------------------------------------------------------------------------*/
/* gf180mcu_padframe:  An 80-pad frame for the Chipalooza analog harness */
/*									   */
/* Written by:								   */
/* Tim Edwards								   */
/* Open Circuit Design, LLC						   */
/* August 2026							   	   */
/* Modified September 2026 with final pin assignments per project.	   */
/*-------------------------------------------------------------------------*/

TEMPLATE_MESSAGE

`default_nettype none

module gf180mcu_padframe (
`ifdef USE_POWER_PINS
    // Pad power connections
    inout wire vdd3v3,		// User project 3.3V power
    inout wire vss3v3,		// Global 3.3V domain ground return
    inout wire vdd5v0,		// Global 5.0V power
    inout wire vss5v0,		// Global 5.0V domain ground return
    inout wire vddd,		// Housekeeping 3.3V power
`endif	/* USE_POWER_PINS */

    // Pad signal connections
    inout wire [11:0] gpio,
    inout wire [3:0] analog,
    inout wire SDO,
    input wire SDI,
    input wire CSB,
    input wire SCK,
    input wire clk,
    inout wire [1:0] s1_an,
    inout wire [1:0] s2_an,
    inout wire [1:0] s3_an,
    inout wire [1:0] s4_an,
    inout wire [1:0] s5_an,
    inout wire [1:0] s6_an,
    inout wire [1:0] s7_an,
    inout wire [0:0] s8_an,
    inout wire [2:0] s9_an,
    inout wire [2:0] s10_an,
    inout wire [0:0] s11_an,
    inout wire [1:0] s12_an,
    inout wire [1:0] s13_an,
    inout wire [1:0] s14_an,
    inout wire [1:0] s15_an,
    inout wire [1:0] s16_an,
    inout wire [1:0] s17_an,
    inout wire [1:0] s18_an,

    // Core signals handled by parse_config.py from config.txt
    INPUT_OUTPUT_LIST

    // Fixed core signal connections
    output wire [11:0] gpio_in,
    output wire [11:0] gpio_zero,
    output wire [11:0] gpio_one,
    input  wire [11:0] gpio_out,
    input  wire [11:0] gpio_oe,
    input  wire [11:0] gpio_ie,
    input  wire [11:0] gpio_slew,
    input  wire [11:0] gpio_schmitt,
    input  wire [11:0] gpio_pullup,
    input  wire [11:0] gpio_pulldown,

    output wire SDO_in,
    output wire SDO_zero,
    output wire SDO_one,
    input  wire SDO_out,
    input  wire SDO_oe,
    input  wire SDO_ie,
    input  wire SDO_slew,
    input  wire SDO_schmitt,
    input  wire SDO_pullup,
    input  wire SDO_pulldown,

    output wire SDI_in,
    output wire SDI_zero,
    output wire SDI_one,
    input  wire SDI_pullup,
    input  wire SDI_pulldown,

    output wire CSB_in,
    output wire CSB_zero,
    output wire CSB_one,
    input  wire CSB_pullup,
    input  wire CSB_pulldown,

    output wire SCK_in,
    output wire SCK_zero,
    output wire SCK_one,
    input  wire SCK_pullup,
    input  wire SCK_pulldown,

    output wire clk_in,
    output wire clk_zero,
    output wire clk_one,
    input  wire clk_pullup,
    input  wire clk_pulldown
);

    // Instantiate the pads:

    // Corner pads

    gf180mcu_ocd_io__cor corner_sw (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vddd),
	    .VSS(vss3v3)
	`endif	/* USE_POWER_PINS */
    );

    gf180mcu_ocd_io__cor corner_se (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vddd),
	    .VSS(vss3v3)
	`endif	/* USE_POWER_PINS */
    );

    gf180mcu_ocd_io__cor corner_nw (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vdd3v3),
	    .VSS(vss3v3)
	`endif	/* USE_POWER_PINS */
    );

    gf180mcu_ocd_io__cor corner_ne (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vdd3v3),
	    .VSS(vss3v3)
	`endif	/* USE_POWER_PINS */
    );

    // 3.3V domain power split cells (custom)

    gf180mcu_ocd_io__v3brk5 splitter[1:0] (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VSS(vss3v3)
	`endif	/* USE_POWER_PINS */
    );

    // Bottom side pads

    gf180mcu_ocd_io__bi_24t pad_SDO (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vddd),
	    .VSS(vss3v3),
	`endif	/* USE_POWER_PINS */
	.PAD(SDO),
	.A(SDO_out),
	.Y(SDO_in),
	.OE(SDO_oe),
	.IE(SDO_ie),
	.PU(SDO_pullup),
	.PD(SDO_pulldown),
	.SL(SDO_slew),
	.CS(SDO_schmitt)
    );

    gf180mcu_ocd_io__in_c pad_SDI (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vddd),
	    .VSS(vss3v3),
	`endif	/* USE_POWER_PINS */
	.PAD(SDI),
	.Y(SDI_in),
	.PU(SDI_pullup),
	.PD(SDI_pulldown)
    );

    gf180mcu_ocd_io__in_c pad_CSB (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vddd),
	    .VSS(vss3v3),
	`endif	/* USE_POWER_PINS */
	.PAD(CSB),
	.Y(CSB_in),
	.PU(CSB_pullup),
	.PD(CSB_pulldown)
    );

    gf180mcu_ocd_io__in_c pad_SCK (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vddd),
	    .VSS(vss3v3),
	`endif	/* USE_POWER_PINS */
	.PAD(SCK),
	.Y(SCK_in),
	.PU(SCK_pullup),
	.PD(SCK_pulldown)
    );

    gf180mcu_ocd_io__in_c pad_clk (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vddd),
	    .VSS(vss3v3),
	`endif	/* USE_POWER_PINS */
	.PAD(clk),
	.Y(clk_in),
	.PU(clk_pullup),
	.PD(clk_pulldown)
    );

    gf180mcu_ocd_io__vdd pad_vddd_0 (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vddd),
	    .VSS(vss3v3)
	`endif	/* USE_POWER_PINS */
    );

    gf180mcu_ocd_io__vdd pad_vddd_1 (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vddd),
	    .VSS(vss3v3)
	`endif	/* USE_POWER_PINS */
    );


    gf180mcu_ocd_io__bi_24t pad_gpio_0 (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vddd),
	    .VSS(vss3v3),
	`endif	/* USE_POWER_PINS */
	.PAD(gpio[0]),
	.A(gpio_out[0]),
	.Y(gpio_in[0]),
	.OE(gpio_oe[0]),
	.IE(gpio_ie[0]),
	.PU(gpio_pullup[0]),
	.PD(gpio_pulldown[0]),
	.SL(gpio_slew[0]),
	.CS(gpio_schmitt[0])
    );

    gf180mcu_ocd_io__bi_24t pad_gpio_1 (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vddd),
	    .VSS(vss3v3),
	`endif	/* USE_POWER_PINS */
	.PAD(gpio[1]),
	.A(gpio_out[1]),
	.Y(gpio_in[1]),
	.OE(gpio_oe[1]),
	.IE(gpio_ie[1]),
	.PU(gpio_pullup[1]),
	.PD(gpio_pulldown[1]),
	.SL(gpio_slew[1]),
	.CS(gpio_schmitt[1])
    );

    gf180mcu_ocd_io__bi_24t pad_gpio_2 (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vddd),
	    .VSS(vss3v3),
	`endif	/* USE_POWER_PINS */
	.PAD(gpio[2]),
	.A(gpio_out[2]),
	.Y(gpio_in[2]),
	.OE(gpio_oe[2]),
	.IE(gpio_ie[2]),
	.PU(gpio_pullup[2]),
	.PD(gpio_pulldown[2]),
	.SL(gpio_slew[2]),
	.CS(gpio_schmitt[2])
    );

    gf180mcu_ocd_io__bi_24t pad_gpio_3 (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vddd),
	    .VSS(vss3v3),
	`endif	/* USE_POWER_PINS */
	.PAD(gpio[3]),
	.A(gpio_out[3]),
	.Y(gpio_in[3]),
	.OE(gpio_oe[3]),
	.IE(gpio_ie[3]),
	.PU(gpio_pullup[3]),
	.PD(gpio_pulldown[3]),
	.SL(gpio_slew[3]),
	.CS(gpio_schmitt[3])
    );

    gf180mcu_ocd_io__bi_24t pad_gpio_4 (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vddd),
	    .VSS(vss3v3),
	`endif	/* USE_POWER_PINS */
	.PAD(gpio[4]),
	.A(gpio_out[4]),
	.Y(gpio_in[4]),
	.OE(gpio_oe[4]),
	.IE(gpio_ie[4]),
	.PU(gpio_pullup[4]),
	.PD(gpio_pulldown[4]),
	.SL(gpio_slew[4]),
	.CS(gpio_schmitt[4])
    );

    gf180mcu_ocd_io__bi_24t pad_gpio_5 (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vddd),
	    .VSS(vss3v3),
	`endif	/* USE_POWER_PINS */
	.PAD(gpio[5]),
	.A(gpio_out[5]),
	.Y(gpio_in[5]),
	.OE(gpio_oe[5]),
	.IE(gpio_ie[5]),
	.PU(gpio_pullup[5]),
	.PD(gpio_pulldown[5]),
	.SL(gpio_slew[5]),
	.CS(gpio_schmitt[5])
    );

    gf180mcu_ocd_io__bi_24t pad_gpio_6 (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vddd),
	    .VSS(vss3v3),
	`endif	/* USE_POWER_PINS */
	.PAD(gpio[6]),
	.A(gpio_out[6]),
	.Y(gpio_in[6]),
	.OE(gpio_oe[6]),
	.IE(gpio_ie[6]),
	.PU(gpio_pullup[6]),
	.PD(gpio_pulldown[6]),
	.SL(gpio_slew[6]),
	.CS(gpio_schmitt[6])
    );

    gf180mcu_ocd_io__bi_24t pad_gpio_7 (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vddd),
	    .VSS(vss3v3),
	`endif	/* USE_POWER_PINS */
	.PAD(gpio[7]),
	.A(gpio_out[7]),
	.Y(gpio_in[7]),
	.OE(gpio_oe[7]),
	.IE(gpio_ie[7]),
	.PU(gpio_pullup[7]),
	.PD(gpio_pulldown[7]),
	.SL(gpio_slew[7]),
	.CS(gpio_schmitt[7])
    );

    // Right side pads

    gf180mcu_ocd_io__dvdd pad_vdd5v0_0 (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vddd),
	    .VSS(vss3v3)
	`endif	/* USE_POWER_PINS */
    );

    gf180mcu_ocd_io__vdd pad_vdd3v3_0 (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vdd3v3),
	    .VSS(vss3v3)
	`endif	/* USE_POWER_PINS */
    );

    gf180mcu_ocd_io__vdd pad_vdd3v3_1 (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vdd3v3),
	    .VSS(vss3v3)
	`endif	/* USE_POWER_PINS */
    );

    PAD_1_0_TYPE pad_s1_an_0 (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vdd3v3),
	    .VSS(vss3v3),
	`endif	/* USE_POWER_PINS */
	PAD_1_0_PAD
	PAD_1_0_SIGNALS
    );

    PAD_1_1_TYPE pad_s1_an_1 (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vdd3v3),
	    .VSS(vss3v3),
	`endif	/* USE_POWER_PINS */
	PAD_1_1_PAD
	PAD_1_1_SIGNALS
    );

    PAD_2_0_TYPE pad_s2_an_0 (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vdd3v3),
	    .VSS(vss3v3),
	`endif	/* USE_POWER_PINS */
	PAD_2_0_PAD
	PAD_2_0_SIGNALS
    );

    PAD_2_1_TYPE pad_s2_an_1 (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vdd3v3),
	    .VSS(vss3v3),
	`endif	/* USE_POWER_PINS */
	PAD_2_1_PAD
	PAD_2_1_SIGNALS
    );

    gf180mcu_ocd_io__dvss pad_vss5v0_0 (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vdd3v3),
	    .VSS(vss3v3)
	`endif	/* USE_POWER_PINS */
    );

    PAD_3_0_TYPE pad_s3_an_0 (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vdd3v3),
	    .VSS(vss3v3),
	`endif	/* USE_POWER_PINS */
	PAD_3_0_PAD
	PAD_3_0_SIGNALS
    );

    PAD_3_1_TYPE pad_s3_an_1 (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vdd3v3),
	    .VSS(vss3v3),
	`endif	/* USE_POWER_PINS */
	PAD_3_1_PAD
	PAD_3_1_SIGNALS
    );

    PAD_4_0_TYPE pad_s4_an_0 (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vdd3v3),
	    .VSS(vss3v3),
	`endif	/* USE_POWER_PINS */
	PAD_4_0_PAD
	PAD_4_0_SIGNALS
    );

    PAD_4_1_TYPE pad_s4_an_1 (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vdd3v3),
	    .VSS(vss3v3),
	`endif	/* USE_POWER_PINS */
	PAD_4_1_PAD
	PAD_4_1_SIGNALS
    );

    gf180mcu_ocd_io__vss pad_vss3v3_0 (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vdd3v3),
	    .VSS(vss3v3)
	`endif	/* USE_POWER_PINS */
    );

    PAD_5_0_TYPE pad_s5_an_0 (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vdd3v3),
	    .VSS(vss3v3),
	`endif	/* USE_POWER_PINS */
	PAD_5_0_PAD
	PAD_5_0_SIGNALS
    );

    PAD_5_1_TYPE pad_s5_an_1 (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vdd3v3),
	    .VSS(vss3v3),
	`endif	/* USE_POWER_PINS */
	PAD_5_1_PAD
	PAD_5_1_SIGNALS
    );

    PAD_6_0_TYPE pad_s6_an_0 (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vdd3v3),
	    .VSS(vss3v3),
	`endif	/* USE_POWER_PINS */
	PAD_6_0_PAD
	PAD_6_0_SIGNALS
    );

    PAD_6_1_TYPE pad_s6_an_1 (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vdd3v3),
	    .VSS(vss3v3),
	`endif	/* USE_POWER_PINS */
	PAD_6_1_PAD
	PAD_6_1_SIGNALS
    );

    gf180mcu_ocd_io__vss pad_vss3v3_1 (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vdd3v3),
	    .VSS(vss3v3)
	`endif	/* USE_POWER_PINS */
    );

    PAD_7_0_TYPE pad_s7_an_0 (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vdd3v3),
	    .VSS(vss3v3),
	`endif	/* USE_POWER_PINS */
	PAD_7_0_PAD
	PAD_7_0_SIGNALS
    );

    PAD_7_1_TYPE pad_s7_an_1 (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vdd3v3),
	    .VSS(vss3v3),
	`endif	/* USE_POWER_PINS */
	PAD_7_1_PAD
	PAD_7_1_SIGNALS
    );

    PAD_8_0_TYPE pad_s8_an_0 (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vdd3v3),
	    .VSS(vss3v3),
	`endif	/* USE_POWER_PINS */
	PAD_8_0_PAD
	PAD_8_0_SIGNALS
    );

    gf180mcu_ocd_io__dvss pad_vss5v0_1 (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vdd3v3),
	    .VSS(vss3v3)
	`endif	/* USE_POWER_PINS */
    );

    PAD_9_0_TYPE pad_s9_an_0 (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vdd3v3),
	    .VSS(vss3v3),
	`endif	/* USE_POWER_PINS */
	PAD_9_0_PAD
	PAD_9_0_SIGNALS
    );

    PAD_9_1_TYPE pad_s9_an_1 (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vdd3v3),
	    .VSS(vss3v3),
	`endif	/* USE_POWER_PINS */
	PAD_9_1_PAD
	PAD_9_1_SIGNALS
    );

    PAD_9_2_TYPE pad_s9_an_2 (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vdd3v3),
	    .VSS(vss3v3),
	`endif	/* USE_POWER_PINS */
	PAD_9_2_PAD
	PAD_9_2_SIGNALS
    );

    // Top side pads

    gf180mcu_ocd_io__vdd pad_vdd3v3_2 (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vdd3v3),
	    .VSS(vss3v3)
	`endif	/* USE_POWER_PINS */
    );

    gf180mcu_ocd_io__bi_24t pad_gpio_8 (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vdd3v3),
	    .VSS(vss3v3),
	`endif	/* USE_POWER_PINS */
	.PAD(gpio[8]),
	.A(gpio_out[8]),
	.Y(gpio_in[8]),
	.OE(gpio_oe[8]),
	.IE(gpio_ie[8]),
	.PU(gpio_pullup[8]),
	.PD(gpio_pulldown[8]),
	.SL(gpio_slew[8]),
	.CS(gpio_schmitt[8])
    );

    gf180mcu_ocd_io__bi_24t pad_gpio_9 (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vdd3v3),
	    .VSS(vss3v3),
	`endif	/* USE_POWER_PINS */
	.PAD(gpio[9]),
	.A(gpio_out[9]),
	.Y(gpio_in[9]),
	.OE(gpio_oe[9]),
	.IE(gpio_ie[9]),
	.PU(gpio_pullup[9]),
	.PD(gpio_pulldown[9]),
	.SL(gpio_slew[9]),
	.CS(gpio_schmitt[9])
    );

    gf180mcu_ocd_io__bi_24t pad_gpio_10 (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vdd3v3),
	    .VSS(vss3v3),
	`endif	/* USE_POWER_PINS */
	.PAD(gpio[10]),
	.A(gpio_out[10]),
	.Y(gpio_in[10]),
	.OE(gpio_oe[10]),
	.IE(gpio_ie[10]),
	.PU(gpio_pullup[10]),
	.PD(gpio_pulldown[10]),
	.SL(gpio_slew[10]),
	.CS(gpio_schmitt[10])
    );

    gf180mcu_ocd_io__bi_24t pad_gpio_11 (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vdd3v3),
	    .VSS(vss3v3),
	`endif	/* USE_POWER_PINS */
	.PAD(gpio[11]),
	.A(gpio_out[11]),
	.Y(gpio_in[11]),
	.OE(gpio_oe[11]),
	.IE(gpio_ie[11]),
	.PU(gpio_pullup[11]),
	.PD(gpio_pulldown[11]),
	.SL(gpio_slew[11]),
	.CS(gpio_schmitt[11])
    );

    gf180mcu_ocd_io__dvss pad_vss5v0_2 (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vdd3v3),
	    .VSS(vss3v3)
	`endif	/* USE_POWER_PINS */
    );

    gf180mcu_ocd_io__asig_5p0 pad_analog_0 (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vdd3v3),
	    .VSS(vss3v3),
	`endif	/* USE_POWER_PINS */
	.ASIG5V(analog[0])
    );

    gf180mcu_ocd_io__asig_5p0 pad_analog_1 (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vdd3v3),
	    .VSS(vss3v3),
	`endif	/* USE_POWER_PINS */
	.ASIG5V(analog[1])
    );

    gf180mcu_ocd_io__asig_5p0 pad_analog_2 (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vdd3v3),
	    .VSS(vss3v3),
	`endif	/* USE_POWER_PINS */
	.ASIG5V(analog[2])
    );

    gf180mcu_ocd_io__asig_5p0 pad_analog_3 (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vdd3v3),
	    .VSS(vss3v3),
	`endif	/* USE_POWER_PINS */
	.ASIG5V(analog[3])
    );

    gf180mcu_ocd_io__dvss pad_vss5v0_3 (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vdd3v3),
	    .VSS(vss3v3)
	`endif	/* USE_POWER_PINS */
    );

    gf180mcu_ocd_io__dvdd pad_vdd5v0_1 (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vdd3v3),
	    .VSS(vss3v3)
	`endif	/* USE_POWER_PINS */
    );

    gf180mcu_ocd_io__dvdd pad_vdd5v0_2 (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vdd3v3),
	    .VSS(vss3v3)
	`endif	/* USE_POWER_PINS */
    );

    PAD_10_0_TYPE pad_s10_an_0 (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vdd3v3),
	    .VSS(vss3v3),
	`endif	/* USE_POWER_PINS */
	PAD_10_0_PAD
	PAD_10_0_SIGNALS
    );

    gf180mcu_ocd_io__vss pad_vss3v3_2 (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vdd3v3),
	    .VSS(vss3v3)
	`endif	/* USE_POWER_PINS */
    );

    // Right side pads

    PAD_10_1_TYPE pad_s10_an_1 (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vdd3v3),
	    .VSS(vss3v3),
	`endif	/* USE_POWER_PINS */
	PAD_10_1_PAD
	PAD_10_1_SIGNALS
    );

    gf180mcu_ocd_io__vss pad_vss3v3_3 (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vdd3v3),
	    .VSS(vss3v3)
	`endif	/* USE_POWER_PINS */
    );

    PAD_10_2_TYPE pad_s10_an_2 (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vdd3v3),
	    .VSS(vss3v3),
	`endif	/* USE_POWER_PINS */
	PAD_10_2_PAD
	PAD_10_2_SIGNALS
    );

    gf180mcu_ocd_io__vss pad_vss3v3_4 (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vdd3v3),
	    .VSS(vss3v3)
	`endif	/* USE_POWER_PINS */
    );

    PAD_11_0_TYPE pad_s11_an_0 (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vdd3v3),
	    .VSS(vss3v3),
	`endif	/* USE_POWER_PINS */
	PAD_11_0_PAD
	PAD_11_0_SIGNALS
    );

    PAD_12_0_TYPE pad_s12_an_0 (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vdd3v3),
	    .VSS(vss3v3),
	`endif	/* USE_POWER_PINS */
	PAD_12_0_PAD
	PAD_12_0_SIGNALS
    );

    PAD_12_1_TYPE pad_s12_an_1 (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vdd3v3),
	    .VSS(vss3v3),
	`endif	/* USE_POWER_PINS */
	PAD_12_1_PAD
	PAD_12_1_SIGNALS
    );

    gf180mcu_ocd_io__dvss pad_vss5v0_4 (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vdd3v3),
	    .VSS(vss3v3)
	`endif	/* USE_POWER_PINS */
    );

    PAD_13_0_TYPE pad_s13_an_0 (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vdd3v3),
	    .VSS(vss3v3),
	`endif	/* USE_POWER_PINS */
	PAD_13_0_PAD
	PAD_13_0_SIGNALS
    );

    PAD_13_1_TYPE pad_s13_an_1 (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vdd3v3),
	    .VSS(vss3v3),
	`endif	/* USE_POWER_PINS */
	PAD_13_1_PAD
	PAD_13_1_SIGNALS
    );

    PAD_14_0_TYPE pad_s14_an_0 (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vdd3v3),
	    .VSS(vss3v3),
	`endif	/* USE_POWER_PINS */
	PAD_14_0_PAD
	PAD_14_0_SIGNALS
    );

    PAD_14_1_TYPE pad_s14_an_1 (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vdd3v3),
	    .VSS(vss3v3),
	`endif	/* USE_POWER_PINS */
	PAD_14_1_PAD
	PAD_14_1_SIGNALS
    );

    gf180mcu_ocd_io__dvss pad_vss5v0_5 (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vdd3v3),
	    .VSS(vss3v3)
	`endif	/* USE_POWER_PINS */
    );

    PAD_15_0_TYPE pad_s15_an_0 (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vdd3v3),
	    .VSS(vss3v3),
	`endif	/* USE_POWER_PINS */
	PAD_15_0_PAD
	PAD_15_0_SIGNALS
    );

    PAD_15_1_TYPE pad_s15_an_1 (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vdd3v3),
	    .VSS(vss3v3),
	`endif	/* USE_POWER_PINS */
	PAD_15_1_PAD
	PAD_15_1_SIGNALS
    );

    PAD_16_0_TYPE pad_s16_an_0 (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vdd3v3),
	    .VSS(vss3v3),
	`endif	/* USE_POWER_PINS */
	PAD_16_0_PAD
	PAD_16_0_SIGNALS
    );

    PAD_16_1_TYPE pad_s16_an_1 (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vdd3v3),
	    .VSS(vss3v3),
	`endif	/* USE_POWER_PINS */
	PAD_16_1_PAD
	PAD_16_1_SIGNALS
    );

    gf180mcu_ocd_io__vss pad_vss3v3_5 (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vdd3v3),
	    .VSS(vss3v3)
	`endif	/* USE_POWER_PINS */
    );

    PAD_17_0_TYPE pad_s17_an_0 (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vdd3v3),
	    .VSS(vss3v3),
	`endif	/* USE_POWER_PINS */
	PAD_17_0_PAD
	PAD_17_0_SIGNALS
    );

    PAD_17_1_TYPE pad_s17_an_1 (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vdd3v3),
	    .VSS(vss3v3),
	`endif	/* USE_POWER_PINS */
	PAD_17_1_PAD
	PAD_17_1_SIGNALS
    );

    PAD_18_0_TYPE pad_s18_an_0 (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vdd3v3),
	    .VSS(vss3v3),
	`endif	/* USE_POWER_PINS */
	PAD_18_0_PAD
	PAD_18_0_SIGNALS
    );

    PAD_18_1_TYPE pad_s18_an_1 (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vdd3v3),
	    .VSS(vss3v3),
	`endif	/* USE_POWER_PINS */
	PAD_18_1_PAD
	PAD_18_1_SIGNALS
    );

    gf180mcu_ocd_io__vdd pad_vdd3v3_3 (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vdd3v3),
	    .VSS(vss3v3)
	`endif	/* USE_POWER_PINS */
    );

    gf180mcu_ocd_io__vdd pad_vdd3v3_4 (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vdd3v3),
	    .VSS(vss3v3)
	`endif	/* USE_POWER_PINS */
    );

    gf180mcu_ocd_io__vss pad_vss3v3_6 (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vddd),
	    .VSS(vss3v3)
	`endif	/* USE_POWER_PINS */
    );

    /* Constant blocks (in fill10x spacers) */

    gf180mcu_ocd_io__fill10x gpio_constants_top [3:0] (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vdd3v3),
	    .VSS(vss3v3)
	`endif	/* USE_POWER_PINS */
	.one(gpio_one[11:8]),
	.zero(gpio_zero[11:8])
    );

    gf180mcu_ocd_io__fill10x gpio_constants_bottom [7:0] (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vddd),
	    .VSS(vss3v3)
	`endif	/* USE_POWER_PINS */
	.one(gpio_one[7:0]),
	.zero(gpio_zero[7:0])
    );

    gf180mcu_ocd_io__fill10x SDO_constants (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vddd),
	    .VSS(vss3v3)
	`endif	/* USE_POWER_PINS */
	.one(SDO_one),
	.zero(SDO_zero)
    );
	
    gf180mcu_ocd_io__fill10x SDI_constants (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vddd),
	    .VSS(vss3v3)
	`endif	/* USE_POWER_PINS */
	.one(SDI_one),
	.zero(SDI_zero)
    );

    gf180mcu_ocd_io__fill10x SCK_constants (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vddd),
	    .VSS(vss3v3)
	`endif	/* USE_POWER_PINS */
	.one(SCK_one),
	.zero(SCK_zero)
    );

    gf180mcu_ocd_io__fill10x CSB_constants (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vddd),
	    .VSS(vss3v3)
	`endif	/* USE_POWER_PINS */
	.one(CSB_one),
	.zero(CSB_zero)
    );

    gf180mcu_ocd_io__fill10x clk_constants (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vddd),
	    .VSS(vss3v3)
	`endif	/* USE_POWER_PINS */
	.one(clk_one),
	.zero(clk_zero)
    );

    /* To be done:  Add constant blocks for user-defined I/O */

    /* Filler pads between each bond pad */
    /* To do:  Count when generating the layout and transfer
     * the counts to the vectors here.
     */

    gf180mcu_ocd_io__fill10 spacer10a [619:0] (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vdd3v3),
	    .VSS(vss3v3)
	`endif	/* USE_POWER_PINS */
    );

    gf180mcu_ocd_io__fill5 spacer5a [63:0] (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vdd3v3),
	    .VSS(vss3v3)
	`endif	/* USE_POWER_PINS */
    );

    gf180mcu_ocd_io__fill1 spacer1a [912:0] (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vdd3v3),
	    .VSS(vss3v3)
	`endif	/* USE_POWER_PINS */
    );

    gf180mcu_ocd_io__fill10 spacer10b [214:0] (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vddd),
	    .VSS(vss3v3)
	`endif	/* USE_POWER_PINS */
    );

    gf180mcu_ocd_io__fill5 spacer5b [17:0] (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vddd),
	    .VSS(vss3v3)
	`endif	/* USE_POWER_PINS */
    );

    gf180mcu_ocd_io__fill1 spacer1b [58:0] (
	`ifdef USE_POWER_PINS
	    .DVDD(vdd5v0),
	    .DVSS(vss5v0),
	    .VDD(vddd),
	    .VSS(vss3v3)
	`endif	/* USE_POWER_PINS */
    );

    /* Non-electrically-connected modules */

    caravel_logo caravel_logo ();
    caravel_motto caravel_motto ();
    copyright_block copyright_block ();
    user_id_textblock user_id_textblock ();
    open_source open_source ();

    /* NOTE: user_id_programming is not in the padframe
     * as was done in the IHP version, but is in the
     * chipalooza_frame block.
     */

endmodule

`default_nettype wire
