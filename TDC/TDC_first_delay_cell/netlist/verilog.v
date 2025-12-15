module TDC_first_delay_cell (REF_IN, DIV_IN, REF_LP, DIV_LP, EN1, EN2,
              CLRN, REF_OUT, DIV_OUT, Q_F, VDD, VSS);

input REF_IN, DIV_IN, REF_LP, DIV_LP;
input EN1, EN2, CLRN;
output REF_OUT, DIV_OUT, Q_F;
inout VDD, VSS;
wire q;
wire qn;
wire q_f;
wire div_out_td;

MUX21T1 mux_21_t1(
.I0(DIV_LP),
.I1(DIV_IN),
.S(EN1),
.Z(DIV_OUT),
.VDD(VDD),
.VSS(VSS));

MUX21T2 mux_21_t2(
.I0(REF_LP),
.I1(REF_IN),
.S(EN2),
.Z(REF_OUT),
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
