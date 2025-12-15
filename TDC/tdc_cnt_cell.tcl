proc tdc_cnt_cell {bit_depth_lct1 bit_depth_lct2} {
  # Create folder TDC.
  set dirname {TDC_cnt_cell}
  file mkdir $dirname
  append dirname {/netlist}
  file mkdir $dirname
  # Create verilog.v TDC.
  set genfile [open $dirname/verilog.v w]
  # Ports.
  set ports {(REF_IN, DIV_IN, CLRN, CNT_1, CNT_2, VDD, VSS);}
  # Module initialization.
  set dirname {TDC_cnt_cell}
  puts $genfile module\ $dirname\ $ports\n
  # Ports input.
  puts $genfile input\ REF_IN,\ DIV_IN,\ CLRN\;
  # Ports output.
  puts $genfile output\ \[[expr $bit_depth_lct1 - 1]\ :\ 0\]\ CNT_1\;
  puts $genfile output\ \[[expr $bit_depth_lct2 - 1]\ :\ 0\]\ CNT_2\;
  # Ports inout.
  puts $genfile inout\ VDD,\ VSS\;
  # Wires.

  # Netlist.
  # Counter LCNT1.
  puts -nonewline $genfile \n
  puts -nonewline $genfile LCNT\ lcnt_1
  puts -nonewline $genfile \(\n
  puts $genfile .C\(DIV_IN\),
  puts $genfile .CLRN\(CLRN\),
  puts $genfile .Z\(CNT_1\),
  puts $genfile .VDD(VDD),
  puts $genfile .VSS(VSS))\;
  # Counter LCNT2.
  puts -nonewline $genfile \n
  puts -nonewline $genfile LCT\ lcnt_2
  puts -nonewline $genfile \(\n
  puts $genfile .C\(REF_IN\),
  puts $genfile .CLRN\(CLRN\),
  puts $genfile .Z\(CNT_2\),
  puts $genfile .VDD(VDD),
  puts $genfile .VSS(VSS))\;

  puts -nonewline $genfile \n
  puts $genfile assign\ Q_F\ \=\ q_f\;

  # End module.
  puts $genfile \nendmodule
  close $genfile
}
