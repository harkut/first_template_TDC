module TDC_cnt_cell (REF_IN, DIV_IN, CLRN, CNT_1, CNT_2, VDD, VSS);

input REF_IN, DIV_IN, CLRN;
output [3 : 0] CNT_1;
output [3 : 0] CNT_2;
inout VDD, VSS;

LCT lct_1(
.C(DIV_IN),
.CLRN(CLRN),
.Z(CNT_1),
.VDD(VDD),
.VSS(VSS));

LCT lct_2(
.C(REF_IN),
.CLRN(CLRN),
.Z(CNT_2),
.VDD(VDD),
.VSS(VSS));

assign Q_F = q_f;

endmodule
