/*
  test.h
 */
//----------------------------------------------------------------------------
#ifndef TEST_H
# define TEST_H 1
//----------------------------------------------------------------------------
#include <systemc>
#include <scv.h>
#include <fstream>
#include <string>
#include <iostream>
#include <cci.h> 
#include <lzpub_cfgdb2.h>
#include <lzvc/common/signal_macroses.h>
#include <lzvc/report_handler/report_handler.h>
#include <lzvc/ckgen/agent.h>
#include <lzvc/rand/rand.h>

#include "TDC_drv.h"
//----------------------------------------------------------------------------

#ifndef TEST
# define TEST 1
#endif

class Test : public sc_core::sc_module {
 public:
  SC_HAS_PROCESS(Test);

  sc_port<tlm::tlm_transport_if<lzvc::ckgen::Transaction, int> > port_drv_ref;
  sc_port<tlm::tlm_transport_if<tdc::Transaction, int> > port_drv_tdc;
  
  Test(sc_core::sc_module_name module_name,
       lzpub::Cfgdb2 db)
      : sc_core::sc_module{module_name},
        port_drv_ref{"port_drv_ref"},
        port_drv_tdc{"port_drv_tdc"},
        db_{db}
  {
    SC_THREAD(MainThread);
  }

 private:
  void MainThread() {    
    lzvc::ckgen::Transaction tr_drv_ref;
    tr_drv_ref.delay = 0;
    tr_drv_ref.post_rst_delay = 0;
    tr_drv_ref.ck_period = db_.Get("ref_period",200000);
    tr_drv_ref.duty_cycle = db_.Get("ref_duty",tr_drv_ref.ck_period/2);
    tr_drv_ref.rst_deassert_delay = 0;
    tr_drv_ref.finish_delay = 0;
    LZVC_INFO(TEST,"tr_drv_ref={"<<tr_drv_ref<<"}");
    port_drv_ref->transport(tr_drv_ref);

    tdc::Transaction tr_drv_tdc;
    lzvc::rand::RandV<unsigned> rnd;
    int jitter_sko_rise = db_.Get("div_jitter_sko",100);
    int jitter_sko_fall = db_.Get("div_jitter_sko",100);

    tr_drv_tdc.jitter_sko_rise = 0;
    tr_drv_tdc.jitter_sko_fall = 0;
    tr_drv_tdc.period = db_.Get("div_period",200000);
    tr_drv_tdc.delay = db_.Get("div_delay",200000);
    tr_drv_tdc.count = db_.Get("div_count",100);
    tr_drv_tdc.rst = true;
    port_drv_tdc->transport(tr_drv_tdc);
    tr_drv_tdc.delay = 0;
    
    for (int conf = 0; conf < tr_drv_tdc.count; ++conf) {
      rnd.Range(0, jitter_sko_rise);
      tr_drv_tdc.jitter_sko_rise = rnd();
      rnd.Range(0, jitter_sko_fall);
      tr_drv_tdc.jitter_sko_fall = rnd();
      port_drv_tdc->transport(tr_drv_tdc);
    }
    
    wait(db_.Get("time_sim",5), SC_US);
    sc_core::sc_stop();
  }

  lzpub::Cfgdb2 db_;
};
//----------------------------------------------------------------------------
#endif //TEST_H
//----------------------------------------------------------------------------

