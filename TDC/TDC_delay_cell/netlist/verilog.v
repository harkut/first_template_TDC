module TDC_delay_cell (REF_IN, DIV_IN, CLRN, REF_OUT, DIV_OUT, Q_F, VDD, VSS);

input REF_IN, DIV_IN, CLRN;
output REF_OUT, DIV_OUT, Q_F;
inout VDD, VSS;
wire q;
wire qn;
wire q_f;
wire div_out_td;

INVT1 inv_t1(
.I(DIV_IN),
.ZN(DIV_OUT),
.VDD(VDD),
.VSS(VSS));

INVT2 inv_t2(
.I(REF_IN),
.ZN(REF_OUT),
.VDD(VDD),
.VSS(VSS));

INVTD inv_td(
.I(DIV_OUT),
.ZN(div_out_td),
.VDD(VDD),
.VSS(VSS));

CKXOR2D0BWP7T30P140HVT xor_0(
.A1(div_out_td),
.A2(q),
.Z(q_f),
.VDD(VDD),
.VSS(VSS));

DETFF detff_0(
.D(DIV_OUT),
.CP(REF_OUT),
.CDN(CLRN),
.Q(q),
.QN(qn),
.VDD(VDD),
.VSS(VSS));

assign Q_F = q_f;

endmodule
