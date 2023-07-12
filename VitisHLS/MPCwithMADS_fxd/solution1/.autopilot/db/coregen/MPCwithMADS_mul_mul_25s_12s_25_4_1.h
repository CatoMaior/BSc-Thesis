// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2021.1 (64-bit)
// Copyright 1986-2021 Xilinx, Inc. All Rights Reserved.
// ==============================================================
#ifndef __MPCwithMADS_mul_mul_25s_12s_25_4_1__HH__
#define __MPCwithMADS_mul_mul_25s_12s_25_4_1__HH__
#include "MPCwithMADS_mul_mul_25s_12s_25_4_1_DSP48_3.h"
#include <systemc>

template<
    int ID,
    int NUM_STAGE,
    int din0_WIDTH,
    int din1_WIDTH,
    int dout_WIDTH>
SC_MODULE(MPCwithMADS_mul_mul_25s_12s_25_4_1) {
    sc_core::sc_in_clk clk;
    sc_core::sc_in<sc_dt::sc_logic> reset;
    sc_core::sc_in<sc_dt::sc_logic> ce;
    sc_core::sc_in< sc_dt::sc_lv<din0_WIDTH> >   din0;
    sc_core::sc_in< sc_dt::sc_lv<din1_WIDTH> >   din1;
    sc_core::sc_out< sc_dt::sc_lv<dout_WIDTH> >   dout;



    MPCwithMADS_mul_mul_25s_12s_25_4_1_DSP48_3 MPCwithMADS_mul_mul_25s_12s_25_4_1_DSP48_3_U;

    SC_CTOR(MPCwithMADS_mul_mul_25s_12s_25_4_1):  MPCwithMADS_mul_mul_25s_12s_25_4_1_DSP48_3_U ("MPCwithMADS_mul_mul_25s_12s_25_4_1_DSP48_3_U") {
        MPCwithMADS_mul_mul_25s_12s_25_4_1_DSP48_3_U.clk(clk);
        MPCwithMADS_mul_mul_25s_12s_25_4_1_DSP48_3_U.rst(reset);
        MPCwithMADS_mul_mul_25s_12s_25_4_1_DSP48_3_U.ce(ce);
        MPCwithMADS_mul_mul_25s_12s_25_4_1_DSP48_3_U.a(din0);
        MPCwithMADS_mul_mul_25s_12s_25_4_1_DSP48_3_U.b(din1);
        MPCwithMADS_mul_mul_25s_12s_25_4_1_DSP48_3_U.p(dout);

    }

};

#endif //
