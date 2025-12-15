module TDC_tb (REF_IN, DIV_IN, CLRN, TDC_C_OUT, TDC_F_OUT)
  (* const integer foreign = "SystemC"; *);

input [47 : 0] TDC_C_OUT;
input [23 : 0] TDC_F_OUT;
output REF_IN, DIV_IN, CLRN;

endmodule
