proc tdc_tb_gen {bit_depth_course bit_depth_fine} {
  # Create folder TDC_tb.
  set dirname {../TDC_tests/TDC_tb}
  file mkdir $dirname
  append dirname {/sv_shell}
  file mkdir $dirname
  # Create verilog.sv TDC_tb.
  set genfile [open $dirname/verilog.sv w]
  # Ports.
  set ports {(REF_IN, DIV_IN, CLRN, TDC_C_OUT, TDC_F_OUT)}
  # SystemC.
  set systemc \ \ (\*\ const\ integer\ foreign\ \=\ \"SystemC\"\;\ \*)\;
  # Module initialization.
  set dirname {TDC_tb}
  puts $genfile module\ $dirname\ $ports\n$systemc\n
  # Ports input.
  puts $genfile input\ \[[expr $bit_depth_course - 1]\ :\ 0\]\ TDC_C_OUT\;
  puts $genfile input\ \[[expr $bit_depth_fine - 1]\ :\ 0\]\ TDC_F_OUT\;
  # Ports output.
  puts $genfile output\ REF_IN,\ DIV_IN,\ CLRN\;
  # End module.
  puts $genfile \nendmodule
  close $genfile
}
