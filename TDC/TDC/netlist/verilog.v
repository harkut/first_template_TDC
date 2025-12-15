module TDC (REF_IN, DIV_IN, CLRN, TDC_OUT, VDD, VSS);

input REF_IN, DIV_IN, CLRN;
output [23 : 0] TDC_OUT;
inout VDD, VSS;
wire [23 : 0] ref_out;
wire [23 : 0] div_out;
wire [23 : 0] q_out;
wire [23 : 0] qn_out;

TDC_cell tdc_cell_0(
.REF_IN(REF_IN),
.DIV_IN(DIV_IN),
.CLRN(CLRN),
.REF_OUT(ref_out[0]),
.DIV_OUT(div_out[0]),
.Q(q_out[0]),
.QN(qn_out[0]),
.VDD(VDD),
.VSS(VSS));

TDC_cell tdc_cell_1(
.REF_IN(ref_out[0]),
.DIV_IN(div_out[0]),
.CLRN(CLRN),
.REF_OUT(ref_out[1]),
.DIV_OUT(div_out[1]),
.Q(q_out[1]),
.QN(qn_out[1]),
.VDD(VDD),
.VSS(VSS));

TDC_cell tdc_cell_2(
.REF_IN(ref_out[1]),
.DIV_IN(div_out[1]),
.CLRN(CLRN),
.REF_OUT(ref_out[2]),
.DIV_OUT(div_out[2]),
.Q(q_out[2]),
.QN(qn_out[2]),
.VDD(VDD),
.VSS(VSS));

TDC_cell tdc_cell_3(
.REF_IN(ref_out[2]),
.DIV_IN(div_out[2]),
.CLRN(CLRN),
.REF_OUT(ref_out[3]),
.DIV_OUT(div_out[3]),
.Q(q_out[3]),
.QN(qn_out[3]),
.VDD(VDD),
.VSS(VSS));

TDC_cell tdc_cell_4(
.REF_IN(ref_out[3]),
.DIV_IN(div_out[3]),
.CLRN(CLRN),
.REF_OUT(ref_out[4]),
.DIV_OUT(div_out[4]),
.Q(q_out[4]),
.QN(qn_out[4]),
.VDD(VDD),
.VSS(VSS));

TDC_cell tdc_cell_5(
.REF_IN(ref_out[4]),
.DIV_IN(div_out[4]),
.CLRN(CLRN),
.REF_OUT(ref_out[5]),
.DIV_OUT(div_out[5]),
.Q(q_out[5]),
.QN(qn_out[5]),
.VDD(VDD),
.VSS(VSS));

TDC_cell tdc_cell_6(
.REF_IN(ref_out[5]),
.DIV_IN(div_out[5]),
.CLRN(CLRN),
.REF_OUT(ref_out[6]),
.DIV_OUT(div_out[6]),
.Q(q_out[6]),
.QN(qn_out[6]),
.VDD(VDD),
.VSS(VSS));

TDC_cell tdc_cell_7(
.REF_IN(ref_out[6]),
.DIV_IN(div_out[6]),
.CLRN(CLRN),
.REF_OUT(ref_out[7]),
.DIV_OUT(div_out[7]),
.Q(q_out[7]),
.QN(qn_out[7]),
.VDD(VDD),
.VSS(VSS));

TDC_cell tdc_cell_8(
.REF_IN(ref_out[7]),
.DIV_IN(div_out[7]),
.CLRN(CLRN),
.REF_OUT(ref_out[8]),
.DIV_OUT(div_out[8]),
.Q(q_out[8]),
.QN(qn_out[8]),
.VDD(VDD),
.VSS(VSS));

TDC_cell tdc_cell_9(
.REF_IN(ref_out[8]),
.DIV_IN(div_out[8]),
.CLRN(CLRN),
.REF_OUT(ref_out[9]),
.DIV_OUT(div_out[9]),
.Q(q_out[9]),
.QN(qn_out[9]),
.VDD(VDD),
.VSS(VSS));

TDC_cell tdc_cell_10(
.REF_IN(ref_out[9]),
.DIV_IN(div_out[9]),
.CLRN(CLRN),
.REF_OUT(ref_out[10]),
.DIV_OUT(div_out[10]),
.Q(q_out[10]),
.QN(qn_out[10]),
.VDD(VDD),
.VSS(VSS));

TDC_cell tdc_cell_11(
.REF_IN(ref_out[10]),
.DIV_IN(div_out[10]),
.CLRN(CLRN),
.REF_OUT(ref_out[11]),
.DIV_OUT(div_out[11]),
.Q(q_out[11]),
.QN(qn_out[11]),
.VDD(VDD),
.VSS(VSS));

TDC_cell tdc_cell_12(
.REF_IN(ref_out[11]),
.DIV_IN(div_out[11]),
.CLRN(CLRN),
.REF_OUT(ref_out[12]),
.DIV_OUT(div_out[12]),
.Q(q_out[12]),
.QN(qn_out[12]),
.VDD(VDD),
.VSS(VSS));

TDC_cell tdc_cell_13(
.REF_IN(ref_out[12]),
.DIV_IN(div_out[12]),
.CLRN(CLRN),
.REF_OUT(ref_out[13]),
.DIV_OUT(div_out[13]),
.Q(q_out[13]),
.QN(qn_out[13]),
.VDD(VDD),
.VSS(VSS));

TDC_cell tdc_cell_14(
.REF_IN(ref_out[13]),
.DIV_IN(div_out[13]),
.CLRN(CLRN),
.REF_OUT(ref_out[14]),
.DIV_OUT(div_out[14]),
.Q(q_out[14]),
.QN(qn_out[14]),
.VDD(VDD),
.VSS(VSS));

TDC_cell tdc_cell_15(
.REF_IN(ref_out[14]),
.DIV_IN(div_out[14]),
.CLRN(CLRN),
.REF_OUT(ref_out[15]),
.DIV_OUT(div_out[15]),
.Q(q_out[15]),
.QN(qn_out[15]),
.VDD(VDD),
.VSS(VSS));

TDC_cell tdc_cell_16(
.REF_IN(ref_out[15]),
.DIV_IN(div_out[15]),
.CLRN(CLRN),
.REF_OUT(ref_out[16]),
.DIV_OUT(div_out[16]),
.Q(q_out[16]),
.QN(qn_out[16]),
.VDD(VDD),
.VSS(VSS));

TDC_cell tdc_cell_17(
.REF_IN(ref_out[16]),
.DIV_IN(div_out[16]),
.CLRN(CLRN),
.REF_OUT(ref_out[17]),
.DIV_OUT(div_out[17]),
.Q(q_out[17]),
.QN(qn_out[17]),
.VDD(VDD),
.VSS(VSS));

TDC_cell tdc_cell_18(
.REF_IN(ref_out[17]),
.DIV_IN(div_out[17]),
.CLRN(CLRN),
.REF_OUT(ref_out[18]),
.DIV_OUT(div_out[18]),
.Q(q_out[18]),
.QN(qn_out[18]),
.VDD(VDD),
.VSS(VSS));

TDC_cell tdc_cell_19(
.REF_IN(ref_out[18]),
.DIV_IN(div_out[18]),
.CLRN(CLRN),
.REF_OUT(ref_out[19]),
.DIV_OUT(div_out[19]),
.Q(q_out[19]),
.QN(qn_out[19]),
.VDD(VDD),
.VSS(VSS));

TDC_cell tdc_cell_20(
.REF_IN(ref_out[19]),
.DIV_IN(div_out[19]),
.CLRN(CLRN),
.REF_OUT(ref_out[20]),
.DIV_OUT(div_out[20]),
.Q(q_out[20]),
.QN(qn_out[20]),
.VDD(VDD),
.VSS(VSS));

TDC_cell tdc_cell_21(
.REF_IN(ref_out[20]),
.DIV_IN(div_out[20]),
.CLRN(CLRN),
.REF_OUT(ref_out[21]),
.DIV_OUT(div_out[21]),
.Q(q_out[21]),
.QN(qn_out[21]),
.VDD(VDD),
.VSS(VSS));

TDC_cell tdc_cell_22(
.REF_IN(ref_out[21]),
.DIV_IN(div_out[21]),
.CLRN(CLRN),
.REF_OUT(ref_out[22]),
.DIV_OUT(div_out[22]),
.Q(q_out[22]),
.QN(qn_out[22]),
.VDD(VDD),
.VSS(VSS));

TDC_cell tdc_cell_23(
.REF_IN(ref_out[22]),
.DIV_IN(div_out[22]),
.CLRN(CLRN),
.REF_OUT(ref_out[23]),
.DIV_OUT(div_out[23]),
.Q(q_out[23]),
.QN(qn_out[23]),
.VDD(VDD),
.VSS(VSS));

assign TDC_OUT[0] = q_out[0];
assign TDC_OUT[1] = q_out[1];
assign TDC_OUT[2] = q_out[2];
assign TDC_OUT[3] = q_out[3];
assign TDC_OUT[4] = q_out[4];
assign TDC_OUT[5] = q_out[5];
assign TDC_OUT[6] = q_out[6];
assign TDC_OUT[7] = q_out[7];
assign TDC_OUT[8] = q_out[8];
assign TDC_OUT[9] = q_out[9];
assign TDC_OUT[10] = q_out[10];
assign TDC_OUT[11] = q_out[11];
assign TDC_OUT[12] = q_out[12];
assign TDC_OUT[13] = q_out[13];
assign TDC_OUT[14] = q_out[14];
assign TDC_OUT[15] = q_out[15];
assign TDC_OUT[16] = q_out[16];
assign TDC_OUT[17] = q_out[17];
assign TDC_OUT[18] = q_out[18];
assign TDC_OUT[19] = q_out[19];
assign TDC_OUT[20] = q_out[20];
assign TDC_OUT[21] = q_out[21];
assign TDC_OUT[22] = q_out[22];
assign TDC_OUT[23] = q_out[23];

endmodule
