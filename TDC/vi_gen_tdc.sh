#!/bin/bash

# Generate TDC TDC symbol.
# Generate TDC TDC_course symbol.
# Generate TDC_tests TDC_tb symbol.
# Generate TDC_tests TDC_test schematic.
echo "Переменные окружения для Cadence."
. ~/cadence.sh
echo "Чистим cdslck у Cadence."
clsAdminTool -are $SPRJ
echo "Create schematic..."
cp $CDSLIB_PLL/cds.lib . 
virtuoso -nograph -log cds_log_temp << EOF
include("sch_sym_tdc_gen.il")
generateSchematicSymbol( $1 )
include("sch_sym_tdc_course_gen.il")
generateSchematicSymbol( $2 )
include("sch_sym_tdc_tb_gen.il")
generateSchematicSymbolTB( $1, $2)
include("sch_tdc_test_gen.il")
generateSchematic( $1, $2 )
exit
EOF
echo "Schematic done."

