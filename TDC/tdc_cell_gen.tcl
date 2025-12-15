proc tdc_cell_gen {bit_depth} {
  # Create folder TDC.
  set dirname {TDC}
  file mkdir $dirname
  append dirname {/netlist}
  file mkdir $dirname
  # Create verilog.v TDC.
  set genfile [open $dirname/verilog.v w]
  # Ports.
  set ports {(REF_IN, DIV_IN, CLRN, TDC_OUT, VDD, VSS);}
  # Module initialization.
  set dirname {TDC}
  puts $genfile module\ $dirname\ $ports\n
  # Ports input.
  puts $genfile input\ REF_IN,\ DIV_IN,\ CLRN\;
  # Ports output.
  puts $genfile output\ \[[expr $bit_depth - 1]\ :\ 0\]\ TDC_OUT\;
  # Ports inout.
  puts $genfile inout\ VDD,\ VSS\;
  # Wires.
  puts $genfile wire\ \[[expr $bit_depth - 1]\ :\ 0\]\ ref_out\;
  puts $genfile wire\ \[[expr $bit_depth - 1]\ :\ 0\]\ div_out\;
  puts $genfile wire\ \[[expr $bit_depth - 1]\ :\ 0\]\ q_out\;
  puts $genfile wire\ \[[expr $bit_depth - 1]\ :\ 0\]\ qn_out\;
  # Netlist.
  puts -nonewline $genfile \n
  puts -nonewline $genfile TDC_cell\ tdc_cell_0
  puts -nonewline $genfile \(\n
  puts $genfile .REF_IN\(REF_IN\),
  puts $genfile .DIV_IN\(DIV_IN\),
  puts $genfile .CLRN(CLRN),
  puts $genfile .REF_OUT\(ref_out\[0\]\),
  puts $genfile .DIV_OUT\(div_out\[0\]\),
  puts $genfile .Q\(q_out\[0\]\),
  puts $genfile .QN\(qn_out\[0\]\),
  puts $genfile .VDD(VDD),
  puts $genfile .VSS(VSS))\;
  for {set i 1} {$i < $bit_depth} {incr i} {
    puts -nonewline $genfile \n
    puts -nonewline $genfile TDC_cell\ tdc_cell_$i
    puts -nonewline $genfile \(\n
    puts $genfile .REF_IN\(ref_out\[[expr $i - 1]\]\),
    puts $genfile .DIV_IN\(div_out\[[expr $i - 1]\]\),
    puts $genfile .CLRN(CLRN),
    puts $genfile .REF_OUT\(ref_out\[$i\]\),
    puts $genfile .DIV_OUT\(div_out\[$i\]\),
    puts $genfile .Q\(q_out\[$i\]\),
    puts $genfile .QN\(qn_out\[$i\]\),
    puts $genfile .VDD(VDD),
    puts $genfile .VSS(VSS))\;
  }
  puts -nonewline $genfile \n
  for {set i 1} {$i <= $bit_depth} {incr i} {
    puts $genfile assign\ TDC_OUT\[[expr $i - 1]\]\ \=\ q_out\[[expr $i - 1]\]\;
  }

  # End module.
  puts $genfile \nendmodule
  close $genfile
}
