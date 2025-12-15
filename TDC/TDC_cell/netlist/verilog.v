module TDC_cell (REF_IN, DIV_IN, CLRN, REF_OUT, DIV_OUT, Q, QN, VDD, VSS);

  input REF_IN;
  input DIV_IN;
  input CLRN;

  output REF_OUT;
  output DIV_OUT;
  output Q;
  output QN;

  inout  VDD;
  inout  VSS;
  
  wire inv_0_0_out;
  wire inv_1_0_out;
  
  INVD20BWP7T30P140HVT inv_0_0(.I(DIV_IN),
                              .ZN(inv_0_0_out),
                              .VDD(VDD),
                              .VSS(VSS));

  INVD20BWP7T30P140HVT inv_0_1(.I(inv_0_0_out),
                              .ZN(DIV_OUT),
                              .VDD(VDD),
                              .VSS(VSS));
  
  INVD8BWP7T30P140HVT inv_1_0(.I(REF_IN),
                              .ZN(inv_1_0_out),
                              .VDD(VDD),
                              .VSS(VSS));

  INVD8BWP7T30P140HVT inv_1_1(.I(inv_1_0_out),
                              .ZN(REF_OUT),
                              .VDD(VDD),
                              .VSS(VSS));
  
  DFCND1BWP7T30P140HVT dffac_0(.D(DIV_IN),
                               .CP(REF_IN),
                               .CDN(CLRN),
                               .Q(Q),
                               .QN(QN),
                               .VDD(VDD),
                               .VSS(VSS));
  
endmodule
