#ifndef TDC_TB_H
# define TDC_TB_H 1

#include <systemc>
#include <scv.h>
#include <fstream>
#include <string>
#include <iostream>
#include <lzpub_cfgdb2.h>
#include <lzpub_general.h>
#include <lzvc/common/signal_macroses.h>
#include <lzvc/report_handler/report_handler.h>
#include <lzvc/ckgen/agent.h>

#include "test.h"
#include "TDC_drv.h"
#include "port_size.h"

#ifndef TDC_TB
# define TDC_TB 1
#endif

class TDC_tb : public sc_core::sc_module {
 public:
  LZVC_SC_IN(sc_bv<PORT_SIZE_TDC_F_OUT>,TDC_F_OUT);
  LZVC_SC_IN(sc_bv<PORT_SIZE_TDC_C_OUT>,TDC_C_OUT);
  
  LZVC_SC_OUT(bool,REF_IN);
  LZVC_SC_OUT(bool,DIV_IN);
  LZVC_SC_OUT(bool,CLRN);

  TDC_tb(sc_core::sc_module_name nm)
      : sc_core::sc_module(nm),
        db_{LZPUB_STRINGIFY(CFGDB)},
        rst_deassert_en_{"rst_deassert_en"},
        drv_ref_{"drv_ref"},
        drv_tdc_{"drv_tdc"},
        test_{"test", db_.Get<lzpub::Cfgdb2>("test")}
  {
    LZVC_INFO(TDC_TB, "TDC_tb begin:");

    rst_deassert_en_.write(true);
    
    drv_ref_.ck(REF_IN);
    drv_ref_.rst(rst_deassert_en_);
    drv_ref_.rst_deassert_en(rst_deassert_en_);

    drv_tdc_.REF_IN(REF_IN);
    drv_tdc_.DIV_IN(DIV_IN);
    drv_tdc_.CLRN(CLRN);
    
    test_.port_drv_ref(drv_ref_);
    test_.port_drv_tdc(drv_tdc_);
    
    LZVC_INFO(TDC_TB, "TDC_tb end.");
  }
     
 private:
  lzpub::Cfgdb2 db_;
  sc_core::sc_signal<bool> rst_deassert_en_;
  
  lzvc::ckgen::Driver drv_ref_;
  tdc::Driver drv_tdc_;
  Test test_;
};

#endif
