module TDC_course (REF_IN, DIV_IN, CLRN, TDC_OUT, VDD, VSS);

input REF_IN, DIV_IN, CLRN;
output [47 : 0] TDC_OUT;
inout VDD, VSS;
wire [47 : 0] div_out;
wire [47 : 0] q_out;
wire [47 : 0] qn_out;

TDC_course_cell tdc_course_cell_0(
.REF_IN(REF_IN),
.DIV_IN(DIV_IN),
.CLRN(CLRN),
.DIV_OUT(div_out[0]),
.Q(q_out[0]),
.QN(qn_out[0]),
.VDD(VDD),
.VSS(VSS));

TDC_course_cell tdc_course_cell_1(
.REF_IN(REF_IN),
.DIV_IN(div_out[0]),
.CLRN(CLRN),
.DIV_OUT(div_out[1]),
.Q(q_out[1]),
.QN(qn_out[1]),
.VDD(VDD),
.VSS(VSS));

TDC_course_cell tdc_course_cell_2(
.REF_IN(REF_IN),
.DIV_IN(div_out[1]),
.CLRN(CLRN),
.DIV_OUT(div_out[2]),
.Q(q_out[2]),
.QN(qn_out[2]),
.VDD(VDD),
.VSS(VSS));

TDC_course_cell tdc_course_cell_3(
.REF_IN(REF_IN),
.DIV_IN(div_out[2]),
.CLRN(CLRN),
.DIV_OUT(div_out[3]),
.Q(q_out[3]),
.QN(qn_out[3]),
.VDD(VDD),
.VSS(VSS));

TDC_course_cell tdc_course_cell_4(
.REF_IN(REF_IN),
.DIV_IN(div_out[3]),
.CLRN(CLRN),
.DIV_OUT(div_out[4]),
.Q(q_out[4]),
.QN(qn_out[4]),
.VDD(VDD),
.VSS(VSS));

TDC_course_cell tdc_course_cell_5(
.REF_IN(REF_IN),
.DIV_IN(div_out[4]),
.CLRN(CLRN),
.DIV_OUT(div_out[5]),
.Q(q_out[5]),
.QN(qn_out[5]),
.VDD(VDD),
.VSS(VSS));

TDC_course_cell tdc_course_cell_6(
.REF_IN(REF_IN),
.DIV_IN(div_out[5]),
.CLRN(CLRN),
.DIV_OUT(div_out[6]),
.Q(q_out[6]),
.QN(qn_out[6]),
.VDD(VDD),
.VSS(VSS));

TDC_course_cell tdc_course_cell_7(
.REF_IN(REF_IN),
.DIV_IN(div_out[6]),
.CLRN(CLRN),
.DIV_OUT(div_out[7]),
.Q(q_out[7]),
.QN(qn_out[7]),
.VDD(VDD),
.VSS(VSS));

TDC_course_cell tdc_course_cell_8(
.REF_IN(REF_IN),
.DIV_IN(div_out[7]),
.CLRN(CLRN),
.DIV_OUT(div_out[8]),
.Q(q_out[8]),
.QN(qn_out[8]),
.VDD(VDD),
.VSS(VSS));

TDC_course_cell tdc_course_cell_9(
.REF_IN(REF_IN),
.DIV_IN(div_out[8]),
.CLRN(CLRN),
.DIV_OUT(div_out[9]),
.Q(q_out[9]),
.QN(qn_out[9]),
.VDD(VDD),
.VSS(VSS));

TDC_course_cell tdc_course_cell_10(
.REF_IN(REF_IN),
.DIV_IN(div_out[9]),
.CLRN(CLRN),
.DIV_OUT(div_out[10]),
.Q(q_out[10]),
.QN(qn_out[10]),
.VDD(VDD),
.VSS(VSS));

TDC_course_cell tdc_course_cell_11(
.REF_IN(REF_IN),
.DIV_IN(div_out[10]),
.CLRN(CLRN),
.DIV_OUT(div_out[11]),
.Q(q_out[11]),
.QN(qn_out[11]),
.VDD(VDD),
.VSS(VSS));

TDC_course_cell tdc_course_cell_12(
.REF_IN(REF_IN),
.DIV_IN(div_out[11]),
.CLRN(CLRN),
.DIV_OUT(div_out[12]),
.Q(q_out[12]),
.QN(qn_out[12]),
.VDD(VDD),
.VSS(VSS));

TDC_course_cell tdc_course_cell_13(
.REF_IN(REF_IN),
.DIV_IN(div_out[12]),
.CLRN(CLRN),
.DIV_OUT(div_out[13]),
.Q(q_out[13]),
.QN(qn_out[13]),
.VDD(VDD),
.VSS(VSS));

TDC_course_cell tdc_course_cell_14(
.REF_IN(REF_IN),
.DIV_IN(div_out[13]),
.CLRN(CLRN),
.DIV_OUT(div_out[14]),
.Q(q_out[14]),
.QN(qn_out[14]),
.VDD(VDD),
.VSS(VSS));

TDC_course_cell tdc_course_cell_15(
.REF_IN(REF_IN),
.DIV_IN(div_out[14]),
.CLRN(CLRN),
.DIV_OUT(div_out[15]),
.Q(q_out[15]),
.QN(qn_out[15]),
.VDD(VDD),
.VSS(VSS));

TDC_course_cell tdc_course_cell_16(
.REF_IN(REF_IN),
.DIV_IN(div_out[15]),
.CLRN(CLRN),
.DIV_OUT(div_out[16]),
.Q(q_out[16]),
.QN(qn_out[16]),
.VDD(VDD),
.VSS(VSS));

TDC_course_cell tdc_course_cell_17(
.REF_IN(REF_IN),
.DIV_IN(div_out[16]),
.CLRN(CLRN),
.DIV_OUT(div_out[17]),
.Q(q_out[17]),
.QN(qn_out[17]),
.VDD(VDD),
.VSS(VSS));

TDC_course_cell tdc_course_cell_18(
.REF_IN(REF_IN),
.DIV_IN(div_out[17]),
.CLRN(CLRN),
.DIV_OUT(div_out[18]),
.Q(q_out[18]),
.QN(qn_out[18]),
.VDD(VDD),
.VSS(VSS));

TDC_course_cell tdc_course_cell_19(
.REF_IN(REF_IN),
.DIV_IN(div_out[18]),
.CLRN(CLRN),
.DIV_OUT(div_out[19]),
.Q(q_out[19]),
.QN(qn_out[19]),
.VDD(VDD),
.VSS(VSS));

TDC_course_cell tdc_course_cell_20(
.REF_IN(REF_IN),
.DIV_IN(div_out[19]),
.CLRN(CLRN),
.DIV_OUT(div_out[20]),
.Q(q_out[20]),
.QN(qn_out[20]),
.VDD(VDD),
.VSS(VSS));

TDC_course_cell tdc_course_cell_21(
.REF_IN(REF_IN),
.DIV_IN(div_out[20]),
.CLRN(CLRN),
.DIV_OUT(div_out[21]),
.Q(q_out[21]),
.QN(qn_out[21]),
.VDD(VDD),
.VSS(VSS));

TDC_course_cell tdc_course_cell_22(
.REF_IN(REF_IN),
.DIV_IN(div_out[21]),
.CLRN(CLRN),
.DIV_OUT(div_out[22]),
.Q(q_out[22]),
.QN(qn_out[22]),
.VDD(VDD),
.VSS(VSS));

TDC_course_cell tdc_course_cell_23(
.REF_IN(REF_IN),
.DIV_IN(div_out[22]),
.CLRN(CLRN),
.DIV_OUT(div_out[23]),
.Q(q_out[23]),
.QN(qn_out[23]),
.VDD(VDD),
.VSS(VSS));

TDC_course_cell tdc_course_cell_24(
.REF_IN(REF_IN),
.DIV_IN(div_out[23]),
.CLRN(CLRN),
.DIV_OUT(div_out[24]),
.Q(q_out[24]),
.QN(qn_out[24]),
.VDD(VDD),
.VSS(VSS));

TDC_course_cell tdc_course_cell_25(
.REF_IN(REF_IN),
.DIV_IN(div_out[24]),
.CLRN(CLRN),
.DIV_OUT(div_out[25]),
.Q(q_out[25]),
.QN(qn_out[25]),
.VDD(VDD),
.VSS(VSS));

TDC_course_cell tdc_course_cell_26(
.REF_IN(REF_IN),
.DIV_IN(div_out[25]),
.CLRN(CLRN),
.DIV_OUT(div_out[26]),
.Q(q_out[26]),
.QN(qn_out[26]),
.VDD(VDD),
.VSS(VSS));

TDC_course_cell tdc_course_cell_27(
.REF_IN(REF_IN),
.DIV_IN(div_out[26]),
.CLRN(CLRN),
.DIV_OUT(div_out[27]),
.Q(q_out[27]),
.QN(qn_out[27]),
.VDD(VDD),
.VSS(VSS));

TDC_course_cell tdc_course_cell_28(
.REF_IN(REF_IN),
.DIV_IN(div_out[27]),
.CLRN(CLRN),
.DIV_OUT(div_out[28]),
.Q(q_out[28]),
.QN(qn_out[28]),
.VDD(VDD),
.VSS(VSS));

TDC_course_cell tdc_course_cell_29(
.REF_IN(REF_IN),
.DIV_IN(div_out[28]),
.CLRN(CLRN),
.DIV_OUT(div_out[29]),
.Q(q_out[29]),
.QN(qn_out[29]),
.VDD(VDD),
.VSS(VSS));

TDC_course_cell tdc_course_cell_30(
.REF_IN(REF_IN),
.DIV_IN(div_out[29]),
.CLRN(CLRN),
.DIV_OUT(div_out[30]),
.Q(q_out[30]),
.QN(qn_out[30]),
.VDD(VDD),
.VSS(VSS));

TDC_course_cell tdc_course_cell_31(
.REF_IN(REF_IN),
.DIV_IN(div_out[30]),
.CLRN(CLRN),
.DIV_OUT(div_out[31]),
.Q(q_out[31]),
.QN(qn_out[31]),
.VDD(VDD),
.VSS(VSS));

TDC_course_cell tdc_course_cell_32(
.REF_IN(REF_IN),
.DIV_IN(div_out[31]),
.CLRN(CLRN),
.DIV_OUT(div_out[32]),
.Q(q_out[32]),
.QN(qn_out[32]),
.VDD(VDD),
.VSS(VSS));

TDC_course_cell tdc_course_cell_33(
.REF_IN(REF_IN),
.DIV_IN(div_out[32]),
.CLRN(CLRN),
.DIV_OUT(div_out[33]),
.Q(q_out[33]),
.QN(qn_out[33]),
.VDD(VDD),
.VSS(VSS));

TDC_course_cell tdc_course_cell_34(
.REF_IN(REF_IN),
.DIV_IN(div_out[33]),
.CLRN(CLRN),
.DIV_OUT(div_out[34]),
.Q(q_out[34]),
.QN(qn_out[34]),
.VDD(VDD),
.VSS(VSS));

TDC_course_cell tdc_course_cell_35(
.REF_IN(REF_IN),
.DIV_IN(div_out[34]),
.CLRN(CLRN),
.DIV_OUT(div_out[35]),
.Q(q_out[35]),
.QN(qn_out[35]),
.VDD(VDD),
.VSS(VSS));

TDC_course_cell tdc_course_cell_36(
.REF_IN(REF_IN),
.DIV_IN(div_out[35]),
.CLRN(CLRN),
.DIV_OUT(div_out[36]),
.Q(q_out[36]),
.QN(qn_out[36]),
.VDD(VDD),
.VSS(VSS));

TDC_course_cell tdc_course_cell_37(
.REF_IN(REF_IN),
.DIV_IN(div_out[36]),
.CLRN(CLRN),
.DIV_OUT(div_out[37]),
.Q(q_out[37]),
.QN(qn_out[37]),
.VDD(VDD),
.VSS(VSS));

TDC_course_cell tdc_course_cell_38(
.REF_IN(REF_IN),
.DIV_IN(div_out[37]),
.CLRN(CLRN),
.DIV_OUT(div_out[38]),
.Q(q_out[38]),
.QN(qn_out[38]),
.VDD(VDD),
.VSS(VSS));

TDC_course_cell tdc_course_cell_39(
.REF_IN(REF_IN),
.DIV_IN(div_out[38]),
.CLRN(CLRN),
.DIV_OUT(div_out[39]),
.Q(q_out[39]),
.QN(qn_out[39]),
.VDD(VDD),
.VSS(VSS));

TDC_course_cell tdc_course_cell_40(
.REF_IN(REF_IN),
.DIV_IN(div_out[39]),
.CLRN(CLRN),
.DIV_OUT(div_out[40]),
.Q(q_out[40]),
.QN(qn_out[40]),
.VDD(VDD),
.VSS(VSS));

TDC_course_cell tdc_course_cell_41(
.REF_IN(REF_IN),
.DIV_IN(div_out[40]),
.CLRN(CLRN),
.DIV_OUT(div_out[41]),
.Q(q_out[41]),
.QN(qn_out[41]),
.VDD(VDD),
.VSS(VSS));

TDC_course_cell tdc_course_cell_42(
.REF_IN(REF_IN),
.DIV_IN(div_out[41]),
.CLRN(CLRN),
.DIV_OUT(div_out[42]),
.Q(q_out[42]),
.QN(qn_out[42]),
.VDD(VDD),
.VSS(VSS));

TDC_course_cell tdc_course_cell_43(
.REF_IN(REF_IN),
.DIV_IN(div_out[42]),
.CLRN(CLRN),
.DIV_OUT(div_out[43]),
.Q(q_out[43]),
.QN(qn_out[43]),
.VDD(VDD),
.VSS(VSS));

TDC_course_cell tdc_course_cell_44(
.REF_IN(REF_IN),
.DIV_IN(div_out[43]),
.CLRN(CLRN),
.DIV_OUT(div_out[44]),
.Q(q_out[44]),
.QN(qn_out[44]),
.VDD(VDD),
.VSS(VSS));

TDC_course_cell tdc_course_cell_45(
.REF_IN(REF_IN),
.DIV_IN(div_out[44]),
.CLRN(CLRN),
.DIV_OUT(div_out[45]),
.Q(q_out[45]),
.QN(qn_out[45]),
.VDD(VDD),
.VSS(VSS));

TDC_course_cell tdc_course_cell_46(
.REF_IN(REF_IN),
.DIV_IN(div_out[45]),
.CLRN(CLRN),
.DIV_OUT(div_out[46]),
.Q(q_out[46]),
.QN(qn_out[46]),
.VDD(VDD),
.VSS(VSS));

TDC_course_cell tdc_course_cell_47(
.REF_IN(REF_IN),
.DIV_IN(div_out[46]),
.CLRN(CLRN),
.DIV_OUT(div_out[47]),
.Q(q_out[47]),
.QN(qn_out[47]),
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
assign TDC_OUT[24] = q_out[24];
assign TDC_OUT[25] = q_out[25];
assign TDC_OUT[26] = q_out[26];
assign TDC_OUT[27] = q_out[27];
assign TDC_OUT[28] = q_out[28];
assign TDC_OUT[29] = q_out[29];
assign TDC_OUT[30] = q_out[30];
assign TDC_OUT[31] = q_out[31];
assign TDC_OUT[32] = q_out[32];
assign TDC_OUT[33] = q_out[33];
assign TDC_OUT[34] = q_out[34];
assign TDC_OUT[35] = q_out[35];
assign TDC_OUT[36] = q_out[36];
assign TDC_OUT[37] = q_out[37];
assign TDC_OUT[38] = q_out[38];
assign TDC_OUT[39] = q_out[39];
assign TDC_OUT[40] = q_out[40];
assign TDC_OUT[41] = q_out[41];
assign TDC_OUT[42] = q_out[42];
assign TDC_OUT[43] = q_out[43];
assign TDC_OUT[44] = q_out[44];
assign TDC_OUT[45] = q_out[45];
assign TDC_OUT[46] = q_out[46];
assign TDC_OUT[47] = q_out[47];

endmodule
