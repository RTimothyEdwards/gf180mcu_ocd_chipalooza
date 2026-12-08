#!/bin/bash
#
# Run klayout DRC on the openframe test chip final (filled) version
# GDS is gf180mcu_ocd_chipalooza_final.gds.gz, top level cell name is
# gf180mcu_ocd_chipalooza (this *is* the version with fill)
#
# Set environment variable PROJECT to the name of the top level
# cell.  If not defined, it defaults to gf180mcu_ocd_openframe.
#
# Note that in the GF version of the harness chip, the final GDS
# layout file has a "_final" suffix, but the top level cell does
# not.
#

export PROJECT=${PROJECT:-gf180mcu_ocd_chipalooza}

export PDK_ROOT=${PDK_ROOT:-/usr/share/pdk}
export PDK=${PDK:-gf180mcuD}

klayout -b -zz -r ${PDK_ROOT}/${PDK}/libs.tech/klayout/tech/drc/gf180mcu.drc -rd input=../gds/${PROJECT}_final.gds.gz -rd report=../validate/${PROJECT}.lyrdb -rd feol=True -rd beol=True -rd conn_drc=True -rd wedge=True -rd run_mode=deep -rd thr=16 -rd topcell=${PROJECT}

echo "Done!"
exit 0
