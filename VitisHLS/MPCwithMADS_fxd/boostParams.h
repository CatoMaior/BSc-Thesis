#ifndef _BOOSTPARAMS_HPP_
#define _BOOSTPARAMS_HPP_

#include <math.h>

// PARAMETERS AND FUNCTIONS DECLARED IN THIS HEADER DEPEND ON THE APPLICATION

// DATA TYPES:

// library for fixed point number representation
//#include "ap_fixed.h"

// TODO switch to fxd
// typedef ap_fixed<12, 7, AP_TRN, AP_WRAP> data_in;
// typedef ap_fixed<12, 2, AP_TRN, AP_WRAP> data_out;
// typedef ap_fixed<18, 7, AP_TRN, AP_WRAP> data_x;
// typedef ap_fixed<18, 2, AP_TRN, AP_WRAP> data_u;
// typedef ap_ufixed<36, 12, AP_TRN, AP_WRAP> data_meshSize;
// typedef ap_int<6> data_meshExp;
// typedef ap_fixed<18, 3, AP_TRN, AP_WRAP> data_rand;
// typedef ap_ufixed<32, 9, AP_TRN, AP_WRAP> data_cost;
// typedef ap_int<12> data_dir;
// typedef ap_fixed<18, 3, AP_TRN, AP_WRAP> data_mat;

typedef double data_in;
typedef double data_out;
typedef double data_x;
typedef double data_u;
typedef double data_meshSize;
typedef double data_meshExp;
typedef double data_rand;
typedef double data_cost;
typedef double data_dir;
typedef double data_mat;


// MPC PARAMETERS:

// number of state variables
// [inductor current; output voltage]
#define NX 2

// number of input variables
// PWM duty cycle
#define NU 1

// number of system parameters
// [input voltage; load resistance]
#define NP 2

// number of reference inputs
// reference output voltage
#define NREF 1

// prediction horizon
#define HORP 5

// control horizon (changes this also requires changing N and D)
#define HORC 2

// number of optimization variables (NU*HORC)
#define N 2

#define C 1
// TODO switch to fxd
// static const ap_ufixed<1, 0, AP_TRN, AP_WRAP> expC = 0.5; //2^-c
static const double expC = 0.5; // 2^-c

// MPC state weights TODO switch to fxd
// static const ap_ufixed<3, 3, AP_TRN, AP_WRAP> Q[NX][NX] = { { 0, 0 }, { 0, 5 } };
static const double Q[NX][NX] = {{0, 0}, {0, 5}};

// MPC input weight TODO switch to fxd
// static const ap_ufixed<13, 0, AP_TRN, AP_WRAP> R = 1;
static const double R = 1;

// MADS PARAMETERS:

// number of MADS iterations
#define K 10

// number of integration points per period
#define N_POINTS 20

// initial frame size
static const data_meshExp D[N] = {-8, -8};

// frame size update
// successful iteration --> frameSize = frameSize / (2*TAU)
// unsuccessful iteration --> frameSize = frameSize * (2*TAU)
// TAU must be a power of 2 for ease of implementation
#define TAU 1

// MADS starting point
static const data_u startingPoint = 0.5;


// BOOST CONVERTER PARAMETERS:

// inductance TODO switch to fxd for every entry
// static const ap_fixed<15, 15, AP_TRN, AP_WRAP> Lnom = 35.9848e-6;
// static const ap_fixed<15, 15, AP_TRN, AP_WRAP> Lsat = 0.5340e-6;
// static const ap_fixed<15, 15, AP_TRN, AP_WRAP> sigmaL = 1.1704;
// static const ap_fixed<15, 15, AP_TRN, AP_WRAP> IL = 2.0973;
// static const ap_fixed<15, 15, AP_TRN, AP_WRAP> Rs = 0.0462;
// static const ap_fixed<15, 15, AP_TRN, AP_WRAP> Rp = 1.7722e3;

static const double Lnom = 35.9848e-6;
static const double Lsat = 0.5340e-6;
static const double sigmaL = 1.1704;
static const double IL = 2.0973;
static const double Rs = 0.0462;
static const double Rp = 1.7722e3;


// TODO delete after updating everything
// static const ap_fixed<15, 15, AP_TRN, AP_WRAP> invL = 1e4;

// iout TODO switch to fxd
// static const ap_fixed<15, 15, AP_TRN, AP_WRAP> iout = 0.5;
static const double iout = 0.5;

// iout TODO switch to fxd (choose right type)
static const double vin = 3;

// capacitance TODO switch to fxd
// static const ap_fixed<17, 17, AP_TRN, AP_WRAP> invC = 330e-6;
static const double invC = 330e-6;

// MOS TODO switch to fxd
// static const ap_fixed<15, 15, AP_TRN, AP_WRAP> Rmos = 250e-3;
static const double Rmos = 250e-3;

// diode TODO switch to fxd
// static const ap_fixed<15, 15, AP_TRN, AP_WRAP> vD = 0.7;
static const double vD = 0.7;

// PWM period (1/f, with f = 50 kHz) (note: this type is right) TODO switch to fxd
// static const ap_ufixed<30, 0, AP_TRN, AP_WRAP> T  = 2e-5;
static const double T = 2e-5;

// duty cycle constraints
static const data_out DMIN = 0.2;
static const data_out DMAX = 0.8;

// current constraints
// static const data_in IMIN = -2.5;
// static const data_in IMAX = 2.5;
static const data_in IMIN = 0;
static const data_in IMAX = 2.5;

// BOOST CONVERTER DYNAMICS:
// x = [iL; vOut]
// switch ON  -->  dx/dt = A0 x + b
// switch OFF -->  dx/dt = A1 x + b
// constant matrices elements
//static data_mat A0[NX][NX] = { { 0, 0 }, { 0, 0 } };
//static data_mat A1[NX][NX] = { { 0, -invL }, { invC, 0 } };
//static data_mat b[NX] = { 0, 0 };

// BOOST CONVERTER DYNAMICS (discrete time):
// switching system --> during the k-th time step,
// iL oscillates between iL_(min,k) and iL_(max,k),
// vOut oscillates between vOut_(min,k) and vOut_(max,k)
// x_k = [iL_(min,k); vOut_(max,k)]
// x_(k+1/2) = [iL_(max,k); vOut_(min,k)]
// switch ON  -->  x_(k+1/2) = Ad0 x_k + bd0
// switch OFF -->  x_(k+1) = Ad1 x_(k+1/2) + bd1
// constant matrices elements
//static data_mat Ad0[NX][NX] = { { 1, 0 }, { 0, 0 } };
//static data_mat Ad1[NX][NX] = { { 0, 0 }, { 0, 0 } };
//static data_mat bd0[NX] = { 0, 0 };
//static data_mat bd1[NX] = { 0, 0 };


// OTHER CONSTANTS

// pi value TODO switch to fxd
// static const ap_ufixed<30, 0, AP_TRN, AP_WRAP> pi = M_PI;
static const double pi = M_PI;

#endif
