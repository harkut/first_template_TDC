module TDC_delay_cells (REF_IN, DIV_IN, CLRN, REF_OUT, DIV_OUT, Q_F, VDD, VSS);

input REF_IN, DIV_IN, CLRN;
output REF_OUT, DIV_OUT;
output [3 : 0] Q_F;
inout VDD, VSS;
wire [3 : 0] ref_out;
wire [3 : 0] div_out;
wire [3 : 0] q_f;

TDC_fisrt_delay_cell tdc__delay_cell_0(
.REF_IN(REF_IN),
.DIV_IN(DIV_IN),
.REF_LP(ref_out[3]),
.DIV_LP(div_out[3]),
.CLRN(CLRN),
.REF_OUT(ref_out[0]),
.DIV_OUT(div_out[0]),
.Q(q_f[0]),
.VDD(VDD),
.VSS(VSS));

TDC_delay_cell tdc_cell_1(
.REF_IN(ref_out[0]),
.DIV_IN(div_out[0]),
.CLRN(CLRN),
.REF_OUT(ref_out[1]),
.DIV_OUT(div_out[1]),
.Q(q_f[1]),
.VDD(VDD),
.VSS(VSS));

TDC_delay_cell tdc_cell_2(
.REF_IN(ref_out[1]),
.DIV_IN(div_out[1]),
.CLRN(CLRN),
.REF_OUT(ref_out[2]),
.DIV_OUT(div_out[2]),
.Q(q_f[2]),
.VDD(VDD),
.VSS(VSS));

TDC_delay_cell tdc_cell_3(
.REF_IN(ref_out[2]),
.DIV_IN(div_out[2]),
.CLRN(CLRN),
.REF_OUT(ref_out[3]),
.DIV_OUT(div_out[3]),
.Q(q_f[3]),
.VDD(VDD),
.VSS(VSS));

assign Q_F[0] = q_f[0];
assign Q_F[1] = q_f[1];
assign Q_F[2] = q_f[2];
assign Q_F[3] = q_f[3];

endmodule
