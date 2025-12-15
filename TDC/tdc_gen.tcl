#!/bin/sh
# the next line restarts using tclsh\
exec tclsh "$0" "$@"
# Sources.
source tdc_first_delay_cell.tcl
source tdc_delay_cell.tcl
source tdc_delay_cells.tcl
source tdc_cnt_cell.tcl
#source tdc_cell_gen.tcl
#source tdc_course_cell_gen.tcl
#source tdc_tb_gen.tcl
# Path to current library.
set curlib [exec pwd]
# Name current library.
set libname [exec basename $[exec pwd]]
# Path to cds.lib.
set cdslib $env(CDSLIB_PLL)/cds.lib
# Define for cds.lib.
set defstr DEFINE\ $libname\ 
append defstr $curlib
# Check and create DEFINE in cds.lib.
set libchannel [open $cdslib]
set libdefflag 1
set line 0
set buf \n
while {[gets $libchannel line] >= 0} {
          append buf $line
          append buf \n
          if {$line eq $defstr} {
                 set libdefflag -1           
                 break
             } else {
                 continue
             }
      }
if {$libdefflag > 0} {
      close $libchannel
      set libchannel [open $cdslib w]
      append buf \n
      append buf \#\ $libname.
      append buf \n
      append buf $defstr
      puts $libchannel $buf
      puts stdout {Create DEFINE \in cds.lib} 
   }     
close $libchannel
# Generate verilog.v TDC.
puts stdout {Enter TDC bit depth:}
set bit_depth_tdc [gets stdin]
puts stdout {Enter LCT1 bit depth:}
set bit_depth_lct1 [gets stdin]
puts stdout {Enter LCT2 bit depth:}
set bit_depth_lct2 [gets stdin]
if {$bit_depth_tdc <= 0 || $bit_depth_lct1 <= 0 || $bit_depth_lct2 <= 0} {
      puts stderr {Invalid Depth value!}
      exit 1
      } else {
       puts stdout {Generating TDC...}
       tdc_first_delay_cell
       tdc_delay_cell
       tdc_delay_cells $bit_depth_tdc
       tdc_cnt_cell $bit_depth_lct1 $bit_depth_lct2
       
       puts stdout {Success generating TDC.}
   }
# Generate schematic.
# set a [exec ./vi_gen_tdc.sh $bit_depth_fine $bit_depth_course &]

