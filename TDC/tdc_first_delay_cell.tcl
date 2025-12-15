proc tdc_first_delay_cell {} {
  # Create folder TDC.
  set dirname {TDC_first_delay_cell}
  file mkdir $dirname
  append dirname {/netlist}
  file mkdir $dirname
  # Create verilog.v TDC.
  set genfile [open $dirname/verilog.v w]
  # Ports.
  set ports {(REF_IN, DIV_IN, REF_LP, DIV_LP, EN1,
              CLRN, REF_OUT, DIV_OUT, Q_F, VDD, VSS);}
  # Module initialization.
  set dirname {TDC_first_delay_cell}
  puts $genfile module\ $dirname\ $ports\n
  # Ports input.
  puts $genfile input\ REF_IN,\ DIV_IN,\ REF_LP,\ DIV_LP\;
  puts $genfile input\ EN1,\ CLRN\;
  # Ports output.
  puts $genfile output\ REF_OUT,\ DIV_OUT,\ Q_F\;
  # Ports inout.
  puts $genfile inout\ VDD,\ VSS\;
  # Wires.
  puts $genfile wire\ q\;
  puts $genfile wire\ q_f\;
  puts $genfile wire\ div_out_td\;
  # Netlist.
  # MUX t1.
  puts -nonewline $genfile \n
  puts -nonewline $genfile CKMUX2D0BWP7T30P140HVT\ mux_21_t1
  puts -nonewline $genfile \(\n
  puts $genfile .I0\(DIV_LP\),
  puts $genfile .I1\(DIV_IN\),
  puts $genfile .S\(EN1\),
  puts $genfile .Z\(DIV_OUT\),
  puts $genfile .VDD(VDD),
  puts $genfile .VSS(VSS))\;
  # Delay td.
  puts -nonewline $genfile \n
  puts -nonewline $genfile INVD0BWP7T30P140HVT\ inv_td
  puts -nonewline $genfile \(\n
  puts $genfile .I\(DIV_OUT\),
  puts $genfile .ZN\(div_out_td\),
  puts $genfile .VDD(VDD),
  puts $genfile .VSS(VSS))\;
  # XOR.
  puts -nonewline $genfile \n
  puts -nonewline $genfile CKXOR2D0BWP7T30P140HVT\ xor_0
  puts -nonewline $genfile \(\n
  puts $genfile .A1\(div_out_td\),
  puts $genfile .A2\(q\),
  puts $genfile .Z\(q_f\),
  puts $genfile .VDD(VDD),
  puts $genfile .VSS(VSS))\;
  # DFF.
  puts -nonewline $genfile \n
  puts -nonewline $genfile DFCNQD1BWP7T30P140HVT\ dff_0
  puts -nonewline $genfile \(\n
  puts $genfile .D\(DIV_OUT\),
  puts $genfile .CP\(REF_OUT\),
  puts $genfile .CDN\(CLRN\),
  puts $genfile .Q\(q\),
  puts $genfile .VDD(VDD),
  puts $genfile .VSS(VSS))\;

  puts -nonewline $genfile \n
  puts $genfile assign\ Q_F\ \=\ q_f\;

  # End module.
  puts $genfile \nendmodule
  close $genfile
}
