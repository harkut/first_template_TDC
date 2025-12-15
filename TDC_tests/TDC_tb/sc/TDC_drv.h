#ifndef TDC_DRV_H
# define TDC_DRV_H 1

#include <tlm>
#include <lzvc/common/signal_macroses.h>
#include <lzvc/common/utilities.h>

#ifndef TDC_DRV
# define TDC_DRV 1
#endif

#ifndef TDC_MON
# define TDC_MON 1
#endif

namespace tdc {

/*************************************************************************/
/*
 * Транзакция
 */
class Transaction {
 public:
  int period;
  int delay; // задержка перед исполнением транзакции [clocks]
  int count;
  int jitter_sko_rise;
  int jitter_sko_fall;
  bool rst;
};
//----------------------------------------------------------------------------
/*
 * Драйвер
 */
class Driver : public sc_core::sc_module,
               public tlm::tlm_transport_if<Transaction, int> {
 public:
  LZVC_SC_IN(bool,REF_IN);
  
  LZVC_SC_OUT(bool,CLRN);
  LZVC_SC_OUT(bool,DIV_IN);
  
  Driver(sc_core::sc_module_name nm)
      : sc_core::sc_module{nm}
  {}
  
  virtual int transport(Transaction const& tr) {
    bool s1{1};
    bool s0{0};
    bool tmp_rst = tr.rst;
    int f1l, f2l, f1r, f2r;
    
    CLRN.write(tmp_rst);
    
    wait(tr.delay, SC_PS);

    f1l = tr.period/4 + tr.jitter_sko_rise;
    f2l = tr.period/4 - tr.jitter_sko_rise;
    f1r = tr.period/4 + tr.jitter_sko_fall;
    f2r = tr.period/4 - tr.jitter_sko_fall;

    // DIV_IN.write(s0);
    // wait(tr.jitter_sko_fall, SC_PS);
    // DIV_IN.write(s1);
    // wait(2000, SC_PS);
    // DIV_IN.write(s0);
    // wait(tr.jitter_sko_fall, SC_PS);
    // DIV_IN.write(s1);
    // wait(2000, SC_PS);
    
    DIV_IN.write(s0);
    wait(f1l, SC_PS);
    DIV_IN.write(s1);
    wait(f2l, SC_PS);
    DIV_IN.write(s1);
    wait(f1r, SC_PS);
    DIV_IN.write(s0);
    wait(f2r, SC_PS);
      
    return 0;
  }

};

/*************************************************************************/
/*
  Монитор
*/
// class Monitor : public sc_core::sc_module
//                 public tlm::tlm_transport_if<Transaction, int> {
//  public:
//   LZVC_SC_IN(bool,REF_IN);

//   SC_HAS_PROCESS(Monitor);
//   Monitor(sc_core::sc_module_name nm,
//           char const* test_value)
//       : sc_core::sc_module{nm},
//         test_value_{test_value}
//     {
//       LZVC_INFO(TDC_MON, "TDC_MON: begin");
//       SC_THREAD(DataFilePrint);
//     }
 
//   void DataFilePrint() {
//     LZVC_INFO(TDC_MON, "TDC_MON: DataFilePrint");
//     test_value_fout_.open(test_value_fn_);
    
//     while (true) {
//       wait(REF_IN.negedge_event());
//       test_value_fout_ << " "
//                        <<  << std::endl;
//     }
//   }

//  private:
//   char const* test_value_;
//   std::ofstream test_value_fout_;
// };
}


#endif
