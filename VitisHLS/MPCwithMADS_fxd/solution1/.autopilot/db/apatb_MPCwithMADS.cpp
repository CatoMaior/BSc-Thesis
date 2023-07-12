#include <systemc>
#include <iostream>
#include <cstdlib>
#include <cstddef>
#include <stdint.h>
#include "SysCFileHandler.h"
#include "ap_int.h"
#include "ap_fixed.h"
#include <complex>
#include <stdbool.h>
#include "autopilot_cbe.h"
#include "hls_stream.h"
#include "hls_half.h"
#include "hls_signal_handler.h"

using namespace std;
using namespace sc_core;
using namespace sc_dt;

// wrapc file define:
#define AUTOTB_TVIN_x_0 "../tv/cdatafile/c.MPCwithMADS.autotvin_x_0.dat"
#define AUTOTB_TVOUT_x_0 "../tv/cdatafile/c.MPCwithMADS.autotvout_x_0.dat"
// wrapc file define:
#define AUTOTB_TVIN_x_1 "../tv/cdatafile/c.MPCwithMADS.autotvin_x_1.dat"
#define AUTOTB_TVOUT_x_1 "../tv/cdatafile/c.MPCwithMADS.autotvout_x_1.dat"
// wrapc file define:
#define AUTOTB_TVIN_lastD "../tv/cdatafile/c.MPCwithMADS.autotvin_lastD.dat"
#define AUTOTB_TVOUT_lastD "../tv/cdatafile/c.MPCwithMADS.autotvout_lastD.dat"
// wrapc file define:
#define AUTOTB_TVIN_par "../tv/cdatafile/c.MPCwithMADS.autotvin_par.dat"
#define AUTOTB_TVOUT_par "../tv/cdatafile/c.MPCwithMADS.autotvout_par.dat"
// wrapc file define:
#define AUTOTB_TVIN_ref "../tv/cdatafile/c.MPCwithMADS.autotvin_ref.dat"
#define AUTOTB_TVOUT_ref "../tv/cdatafile/c.MPCwithMADS.autotvout_ref.dat"
// wrapc file define:
#define AUTOTB_TVIN_uOpt "../tv/cdatafile/c.MPCwithMADS.autotvin_uOpt.dat"
#define AUTOTB_TVOUT_uOpt "../tv/cdatafile/c.MPCwithMADS.autotvout_uOpt.dat"

#define INTER_TCL "../tv/cdatafile/ref.tcl"

// tvout file define:
#define AUTOTB_TVOUT_PC_x_0 "../tv/rtldatafile/rtl.MPCwithMADS.autotvout_x_0.dat"
// tvout file define:
#define AUTOTB_TVOUT_PC_x_1 "../tv/rtldatafile/rtl.MPCwithMADS.autotvout_x_1.dat"
// tvout file define:
#define AUTOTB_TVOUT_PC_lastD "../tv/rtldatafile/rtl.MPCwithMADS.autotvout_lastD.dat"
// tvout file define:
#define AUTOTB_TVOUT_PC_par "../tv/rtldatafile/rtl.MPCwithMADS.autotvout_par.dat"
// tvout file define:
#define AUTOTB_TVOUT_PC_ref "../tv/rtldatafile/rtl.MPCwithMADS.autotvout_ref.dat"
// tvout file define:
#define AUTOTB_TVOUT_PC_uOpt "../tv/rtldatafile/rtl.MPCwithMADS.autotvout_uOpt.dat"

class INTER_TCL_FILE {
  public:
INTER_TCL_FILE(const char* name) {
  mName = name; 
  x_0_depth = 0;
  x_1_depth = 0;
  lastD_depth = 0;
  par_depth = 0;
  ref_depth = 0;
  uOpt_depth = 0;
  trans_num =0;
}
~INTER_TCL_FILE() {
  mFile.open(mName);
  if (!mFile.good()) {
    cout << "Failed to open file ref.tcl" << endl;
    exit (1); 
  }
  string total_list = get_depth_list();
  mFile << "set depth_list {\n";
  mFile << total_list;
  mFile << "}\n";
  mFile << "set trans_num "<<trans_num<<endl;
  mFile.close();
}
string get_depth_list () {
  stringstream total_list;
  total_list << "{x_0 " << x_0_depth << "}\n";
  total_list << "{x_1 " << x_1_depth << "}\n";
  total_list << "{lastD " << lastD_depth << "}\n";
  total_list << "{par " << par_depth << "}\n";
  total_list << "{ref " << ref_depth << "}\n";
  total_list << "{uOpt " << uOpt_depth << "}\n";
  return total_list.str();
}
void set_num (int num , int* class_num) {
  (*class_num) = (*class_num) > num ? (*class_num) : num;
}
void set_string(std::string list, std::string* class_list) {
  (*class_list) = list;
}
  public:
    int x_0_depth;
    int x_1_depth;
    int lastD_depth;
    int par_depth;
    int ref_depth;
    int uOpt_depth;
    int trans_num;
  private:
    ofstream mFile;
    const char* mName;
};

static void RTLOutputCheckAndReplacement(std::string &AESL_token, std::string PortName) {
  bool no_x = false;
  bool err = false;

  no_x = false;
  // search and replace 'X' with '0' from the 3rd char of token
  while (!no_x) {
    size_t x_found = AESL_token.find('X', 0);
    if (x_found != string::npos) {
      if (!err) { 
        cerr << "WARNING: [SIM 212-201] RTL produces unknown value 'X' on port" 
             << PortName << ", possible cause: There are uninitialized variables in the C design."
             << endl; 
        err = true;
      }
      AESL_token.replace(x_found, 1, "0");
    } else
      no_x = true;
  }
  no_x = false;
  // search and replace 'x' with '0' from the 3rd char of token
  while (!no_x) {
    size_t x_found = AESL_token.find('x', 2);
    if (x_found != string::npos) {
      if (!err) { 
        cerr << "WARNING: [SIM 212-201] RTL produces unknown value 'x' on port" 
             << PortName << ", possible cause: There are uninitialized variables in the C design."
             << endl; 
        err = true;
      }
      AESL_token.replace(x_found, 1, "0");
    } else
      no_x = true;
  }
}
struct __cosim_s4__ { char data[4]; };
struct __cosim_s8__ { char data[8]; };
extern "C" void MPCwithMADS_hw_stub_wrapper(volatile void *, volatile void *, __cosim_s4__*, __cosim_s8__*, volatile void *, volatile void *);

extern "C" void apatb_MPCwithMADS_hw(volatile void * __xlx_apatb_param_x_0, volatile void * __xlx_apatb_param_x_1, __cosim_s4__* __xlx_apatb_param_lastD, __cosim_s8__* __xlx_apatb_param_par, volatile void * __xlx_apatb_param_ref, volatile void * __xlx_apatb_param_uOpt) {
  refine_signal_handler();
  fstream wrapc_switch_file_token;
  wrapc_switch_file_token.open(".hls_cosim_wrapc_switch.log");
  int AESL_i;
  if (wrapc_switch_file_token.good())
  {

    CodeState = ENTER_WRAPC_PC;
    static unsigned AESL_transaction_pc = 0;
    string AESL_token;
    string AESL_num;{
      static ifstream rtl_tv_out_file;
      if (!rtl_tv_out_file.is_open()) {
        rtl_tv_out_file.open(AUTOTB_TVOUT_PC_uOpt);
        if (rtl_tv_out_file.good()) {
          rtl_tv_out_file >> AESL_token;
          if (AESL_token != "[[[runtime]]]")
            exit(1);
        }
      }
  
      if (rtl_tv_out_file.good()) {
        rtl_tv_out_file >> AESL_token; 
        rtl_tv_out_file >> AESL_num;  // transaction number
        if (AESL_token != "[[transaction]]") {
          cerr << "Unexpected token: " << AESL_token << endl;
          exit(1);
        }
        if (atoi(AESL_num.c_str()) == AESL_transaction_pc) {
          std::vector<sc_bv<32> > uOpt_pc_buffer(1);
          int i = 0;

          rtl_tv_out_file >> AESL_token; //data
          while (AESL_token != "[[/transaction]]"){

            RTLOutputCheckAndReplacement(AESL_token, "uOpt");
  
            // push token into output port buffer
            if (AESL_token != "") {
              uOpt_pc_buffer[i] = AESL_token.c_str();;
              i++;
            }
  
            rtl_tv_out_file >> AESL_token; //data or [[/transaction]]
            if (AESL_token == "[[[/runtime]]]" || rtl_tv_out_file.eof())
              exit(1);
          }
          if (i > 0) {{
            int i = 0;
            for (int j = 0, e = 1; j < e; j += 1, ++i) {((char*)__xlx_apatb_param_uOpt)[j*4+0] = uOpt_pc_buffer[i].range(7, 0).to_int64();
((char*)__xlx_apatb_param_uOpt)[j*4+1] = uOpt_pc_buffer[i].range(15, 8).to_int64();
((char*)__xlx_apatb_param_uOpt)[j*4+2] = uOpt_pc_buffer[i].range(23, 16).to_int64();
((char*)__xlx_apatb_param_uOpt)[j*4+3] = uOpt_pc_buffer[i].range(31, 24).to_int64();
}}}
        } // end transaction
      } // end file is good
    } // end post check logic bolck
  
    AESL_transaction_pc++;
    return ;
  }
static unsigned AESL_transaction;
static AESL_FILE_HANDLER aesl_fh;
static INTER_TCL_FILE tcl_file(INTER_TCL);
std::vector<char> __xlx_sprintf_buffer(1024);
CodeState = ENTER_WRAPC;
//x_0
aesl_fh.touch(AUTOTB_TVIN_x_0);
aesl_fh.touch(AUTOTB_TVOUT_x_0);
//x_1
aesl_fh.touch(AUTOTB_TVIN_x_1);
aesl_fh.touch(AUTOTB_TVOUT_x_1);
//lastD
aesl_fh.touch(AUTOTB_TVIN_lastD);
aesl_fh.touch(AUTOTB_TVOUT_lastD);
//par
aesl_fh.touch(AUTOTB_TVIN_par);
aesl_fh.touch(AUTOTB_TVOUT_par);
//ref
aesl_fh.touch(AUTOTB_TVIN_ref);
aesl_fh.touch(AUTOTB_TVOUT_ref);
//uOpt
aesl_fh.touch(AUTOTB_TVIN_uOpt);
aesl_fh.touch(AUTOTB_TVOUT_uOpt);
CodeState = DUMP_INPUTS;
// print x_0 Transactions
{
  sprintf(__xlx_sprintf_buffer.data(), "[[transaction]] %d\n", AESL_transaction);
  aesl_fh.write(AUTOTB_TVIN_x_0, __xlx_sprintf_buffer.data());
  {
    sc_bv<32> __xlx_tmp_lv = *((int*)__xlx_apatb_param_x_0);

    std::string s(__xlx_tmp_lv.to_string(SC_HEX));
    aesl_fh.write(AUTOTB_TVIN_x_0, s.append("\n")); 
  }
  tcl_file.set_num(1, &tcl_file.x_0_depth);
  sprintf(__xlx_sprintf_buffer.data(), "[[/transaction]] \n");
  aesl_fh.write(AUTOTB_TVIN_x_0, __xlx_sprintf_buffer.data());
}
// print x_1 Transactions
{
  sprintf(__xlx_sprintf_buffer.data(), "[[transaction]] %d\n", AESL_transaction);
  aesl_fh.write(AUTOTB_TVIN_x_1, __xlx_sprintf_buffer.data());
  {
    sc_bv<32> __xlx_tmp_lv = *((int*)__xlx_apatb_param_x_1);

    std::string s(__xlx_tmp_lv.to_string(SC_HEX));
    aesl_fh.write(AUTOTB_TVIN_x_1, s.append("\n")); 
  }
  tcl_file.set_num(1, &tcl_file.x_1_depth);
  sprintf(__xlx_sprintf_buffer.data(), "[[/transaction]] \n");
  aesl_fh.write(AUTOTB_TVIN_x_1, __xlx_sprintf_buffer.data());
}
// print lastD Transactions
{
  sprintf(__xlx_sprintf_buffer.data(), "[[transaction]] %d\n", AESL_transaction);
  aesl_fh.write(AUTOTB_TVIN_lastD, __xlx_sprintf_buffer.data());
  {
    sc_bv<32> __xlx_tmp_lv = *((int*)__xlx_apatb_param_lastD);

    std::string s(__xlx_tmp_lv.to_string(SC_HEX));
    aesl_fh.write(AUTOTB_TVIN_lastD, s.append("\n")); 
  }
  tcl_file.set_num(1, &tcl_file.lastD_depth);
  sprintf(__xlx_sprintf_buffer.data(), "[[/transaction]] \n");
  aesl_fh.write(AUTOTB_TVIN_lastD, __xlx_sprintf_buffer.data());
}
// print par Transactions
{
  sprintf(__xlx_sprintf_buffer.data(), "[[transaction]] %d\n", AESL_transaction);
  aesl_fh.write(AUTOTB_TVIN_par, __xlx_sprintf_buffer.data());
  {
    sc_bv<64> __xlx_tmp_lv = *((long long*)__xlx_apatb_param_par);

    std::string s(__xlx_tmp_lv.to_string(SC_HEX));
    aesl_fh.write(AUTOTB_TVIN_par, s.append("\n")); 
  }
  tcl_file.set_num(1, &tcl_file.par_depth);
  sprintf(__xlx_sprintf_buffer.data(), "[[/transaction]] \n");
  aesl_fh.write(AUTOTB_TVIN_par, __xlx_sprintf_buffer.data());
}
unsigned __xlx_offset_byte_param_ref = 0;
// print ref Transactions
{
  sprintf(__xlx_sprintf_buffer.data(), "[[transaction]] %d\n", AESL_transaction);
  aesl_fh.write(AUTOTB_TVIN_ref, __xlx_sprintf_buffer.data());
  {  __xlx_offset_byte_param_ref = 0*4;
  if (__xlx_apatb_param_ref) {
    for (int j = 0  - 0, e = 1 - 0; j != e; ++j) {
sc_bv<32> __xlx_tmp_lv = ((int*)__xlx_apatb_param_ref)[j];

    std::string s(__xlx_tmp_lv.to_string(SC_HEX));
    aesl_fh.write(AUTOTB_TVIN_ref, s.append("\n")); 
      }
  }
}
  tcl_file.set_num(1, &tcl_file.ref_depth);
  sprintf(__xlx_sprintf_buffer.data(), "[[/transaction]] \n");
  aesl_fh.write(AUTOTB_TVIN_ref, __xlx_sprintf_buffer.data());
}
unsigned __xlx_offset_byte_param_uOpt = 0;
// print uOpt Transactions
{
  sprintf(__xlx_sprintf_buffer.data(), "[[transaction]] %d\n", AESL_transaction);
  aesl_fh.write(AUTOTB_TVIN_uOpt, __xlx_sprintf_buffer.data());
  {  __xlx_offset_byte_param_uOpt = 0*4;
  if (__xlx_apatb_param_uOpt) {
    for (int j = 0  - 0, e = 1 - 0; j != e; ++j) {
sc_bv<32> __xlx_tmp_lv = ((int*)__xlx_apatb_param_uOpt)[j];

    std::string s(__xlx_tmp_lv.to_string(SC_HEX));
    aesl_fh.write(AUTOTB_TVIN_uOpt, s.append("\n")); 
      }
  }
}
  tcl_file.set_num(1, &tcl_file.uOpt_depth);
  sprintf(__xlx_sprintf_buffer.data(), "[[/transaction]] \n");
  aesl_fh.write(AUTOTB_TVIN_uOpt, __xlx_sprintf_buffer.data());
}
CodeState = CALL_C_DUT;
MPCwithMADS_hw_stub_wrapper(__xlx_apatb_param_x_0, __xlx_apatb_param_x_1, __xlx_apatb_param_lastD, __xlx_apatb_param_par, __xlx_apatb_param_ref, __xlx_apatb_param_uOpt);
CodeState = DUMP_OUTPUTS;
// print uOpt Transactions
{
  sprintf(__xlx_sprintf_buffer.data(), "[[transaction]] %d\n", AESL_transaction);
  aesl_fh.write(AUTOTB_TVOUT_uOpt, __xlx_sprintf_buffer.data());
  {  __xlx_offset_byte_param_uOpt = 0*4;
  if (__xlx_apatb_param_uOpt) {
    for (int j = 0  - 0, e = 1 - 0; j != e; ++j) {
sc_bv<32> __xlx_tmp_lv = ((int*)__xlx_apatb_param_uOpt)[j];

    std::string s(__xlx_tmp_lv.to_string(SC_HEX));
    aesl_fh.write(AUTOTB_TVOUT_uOpt, s.append("\n")); 
      }
  }
}
  tcl_file.set_num(1, &tcl_file.uOpt_depth);
  sprintf(__xlx_sprintf_buffer.data(), "[[/transaction]] \n");
  aesl_fh.write(AUTOTB_TVOUT_uOpt, __xlx_sprintf_buffer.data());
}
CodeState = DELETE_CHAR_BUFFERS;
AESL_transaction++;
tcl_file.set_num(AESL_transaction , &tcl_file.trans_num);
}
