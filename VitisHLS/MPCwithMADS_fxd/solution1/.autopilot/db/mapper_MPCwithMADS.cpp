#include <systemc>
#include <vector>
#include <iostream>
#include "hls_stream.h"
#include "ap_int.h"
#include "ap_fixed.h"
using namespace std;
using namespace sc_dt;
class AESL_RUNTIME_BC {
  public:
    AESL_RUNTIME_BC(const char* name) {
      file_token.open( name);
      if (!file_token.good()) {
        cout << "Failed to open tv file " << name << endl;
        exit (1);
      }
      file_token >> mName;//[[[runtime]]]
    }
    ~AESL_RUNTIME_BC() {
      file_token.close();
    }
    int read_size () {
      int size = 0;
      file_token >> mName;//[[transaction]]
      file_token >> mName;//transaction number
      file_token >> mName;//pop_size
      size = atoi(mName.c_str());
      file_token >> mName;//[[/transaction]]
      return size;
    }
  public:
    fstream file_token;
    string mName;
};
struct __cosim_s4__ { char data[4]; };
struct __cosim_s8__ { char data[8]; };
extern "C" void MPCwithMADS(volatile void *, volatile void *, __cosim_s4__, __cosim_s8__, int*, int*);
extern "C" void apatb_MPCwithMADS_hw(volatile void * __xlx_apatb_param_x_0, volatile void * __xlx_apatb_param_x_1, __cosim_s4__* __xlx_apatb_param_lastD, __cosim_s8__* __xlx_apatb_param_par, volatile void * __xlx_apatb_param_ref, volatile void * __xlx_apatb_param_uOpt) {
  // Collect __xlx_ref__tmp_vec
  vector<sc_bv<32> >__xlx_ref__tmp_vec;
  for (int j = 0, e = 1; j != e; ++j) {
    sc_bv<32> _xlx_tmp_sc;
    _xlx_tmp_sc.range(7, 0) = ((char*)__xlx_apatb_param_ref)[j*4+0];
    _xlx_tmp_sc.range(15, 8) = ((char*)__xlx_apatb_param_ref)[j*4+1];
    _xlx_tmp_sc.range(23, 16) = ((char*)__xlx_apatb_param_ref)[j*4+2];
    _xlx_tmp_sc.range(31, 24) = ((char*)__xlx_apatb_param_ref)[j*4+3];
    __xlx_ref__tmp_vec.push_back(_xlx_tmp_sc);
  }
  int __xlx_size_param_ref = 1;
  int __xlx_offset_param_ref = 0;
  int __xlx_offset_byte_param_ref = 0*4;
  int* __xlx_ref__input_buffer= new int[__xlx_ref__tmp_vec.size()];
  for (int i = 0; i < __xlx_ref__tmp_vec.size(); ++i) {
    __xlx_ref__input_buffer[i] = __xlx_ref__tmp_vec[i].range(31, 0).to_uint64();
  }
  // Collect __xlx_uOpt__tmp_vec
  vector<sc_bv<32> >__xlx_uOpt__tmp_vec;
  for (int j = 0, e = 1; j != e; ++j) {
    sc_bv<32> _xlx_tmp_sc;
    _xlx_tmp_sc.range(7, 0) = ((char*)__xlx_apatb_param_uOpt)[j*4+0];
    _xlx_tmp_sc.range(15, 8) = ((char*)__xlx_apatb_param_uOpt)[j*4+1];
    _xlx_tmp_sc.range(23, 16) = ((char*)__xlx_apatb_param_uOpt)[j*4+2];
    _xlx_tmp_sc.range(31, 24) = ((char*)__xlx_apatb_param_uOpt)[j*4+3];
    __xlx_uOpt__tmp_vec.push_back(_xlx_tmp_sc);
  }
  int __xlx_size_param_uOpt = 1;
  int __xlx_offset_param_uOpt = 0;
  int __xlx_offset_byte_param_uOpt = 0*4;
  int* __xlx_uOpt__input_buffer= new int[__xlx_uOpt__tmp_vec.size()];
  for (int i = 0; i < __xlx_uOpt__tmp_vec.size(); ++i) {
    __xlx_uOpt__input_buffer[i] = __xlx_uOpt__tmp_vec[i].range(31, 0).to_uint64();
  }
  // DUT call
  MPCwithMADS(__xlx_apatb_param_x_0, __xlx_apatb_param_x_1, *__xlx_apatb_param_lastD, *__xlx_apatb_param_par, __xlx_ref__input_buffer, __xlx_uOpt__input_buffer);
// print __xlx_apatb_param_ref
  sc_bv<32>*__xlx_ref_output_buffer = new sc_bv<32>[__xlx_size_param_ref];
  for (int i = 0; i < __xlx_size_param_ref; ++i) {
    __xlx_ref_output_buffer[i] = __xlx_ref__input_buffer[i+__xlx_offset_param_ref];
  }
  for (int i = 0; i < __xlx_size_param_ref; ++i) {
    ((char*)__xlx_apatb_param_ref)[i*4+0] = __xlx_ref_output_buffer[i].range(7, 0).to_uint();
    ((char*)__xlx_apatb_param_ref)[i*4+1] = __xlx_ref_output_buffer[i].range(15, 8).to_uint();
    ((char*)__xlx_apatb_param_ref)[i*4+2] = __xlx_ref_output_buffer[i].range(23, 16).to_uint();
    ((char*)__xlx_apatb_param_ref)[i*4+3] = __xlx_ref_output_buffer[i].range(31, 24).to_uint();
  }
// print __xlx_apatb_param_uOpt
  sc_bv<32>*__xlx_uOpt_output_buffer = new sc_bv<32>[__xlx_size_param_uOpt];
  for (int i = 0; i < __xlx_size_param_uOpt; ++i) {
    __xlx_uOpt_output_buffer[i] = __xlx_uOpt__input_buffer[i+__xlx_offset_param_uOpt];
  }
  for (int i = 0; i < __xlx_size_param_uOpt; ++i) {
    ((char*)__xlx_apatb_param_uOpt)[i*4+0] = __xlx_uOpt_output_buffer[i].range(7, 0).to_uint();
    ((char*)__xlx_apatb_param_uOpt)[i*4+1] = __xlx_uOpt_output_buffer[i].range(15, 8).to_uint();
    ((char*)__xlx_apatb_param_uOpt)[i*4+2] = __xlx_uOpt_output_buffer[i].range(23, 16).to_uint();
    ((char*)__xlx_apatb_param_uOpt)[i*4+3] = __xlx_uOpt_output_buffer[i].range(31, 24).to_uint();
  }
}
