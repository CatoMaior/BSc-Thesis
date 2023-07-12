#ifndef _BOOSTPARAMS_HPP_
#define _BOOSTPARAMS_HPP_

#include "ap_fixed.h"
#include <math.h>

// PARAMETERS AND FUNCTIONS DECLARED IN THIS HEADER DEPEND ON THE APPLICATION

// DATA TYPES:

typedef ap_fixed<32, 7, AP_TRN, AP_WRAP> data_x;
typedef ap_fixed<32, 1, AP_TRN, AP_WRAP> data_u;
typedef ap_ufixed<36, 12, AP_TRN, AP_WRAP> data_meshSize;
typedef ap_int<6> data_meshExp;
typedef ap_fixed<18, 3, AP_TRN, AP_WRAP> data_rand;
typedef ap_ufixed<32, 10, AP_TRN, AP_WRAP> data_cost;
typedef ap_int<12> data_dir;
typedef ap_fixed<32, 8, AP_TRN, AP_WRAP> data_mat;

typedef struct s_par {
    ap_ufixed<18, 2, AP_TRN, AP_WRAP> vIn;
    ap_ufixed<1, 0, AP_TRN, AP_WRAP> iOut;
} data_par;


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

// control horizon
#define HORC 2

// number of optimization variables (NU*HORC)
#define N 2

#define C 1
static const ap_ufixed<1, 0, AP_TRN, AP_WRAP> expC = 0.5; // 2^-c

static const ap_ufixed<3, 3, AP_TRN, AP_WRAP> Q[NX][NX] = {{0, 0}, {0, 5}};

// MPC input weight
static const ap_uint<1> R = 1;


// MADS PARAMETERS:

// number of MADS iterations
#define K 10

// number of integration points per period
static const ap_uint<5> N_POINTS = 20;

// initial frame size
static const data_meshExp D[N] = {-8, -8};

// frame size update
// successful iteration --> frameSize = frameSize / (2*TAU)
// unsuccessful iteration --> frameSize = frameSize * (2*TAU)
// TAU must be a power of 2 for ease of implementation
#define TAU 1

// MADS starting point
static const data_u startingPoint[N] = {0.5, 0.5};

// BOOST CONVERTER PARAMETERS:

// inductance
static const ap_ufixed<32, 6, AP_TRN, AP_WRAP> Lnom = 35.9848;
static const ap_ufixed<32, 0, AP_TRN, AP_WRAP> Lsat = 0.5340;
static const ap_ufixed<19, 1, AP_TRN, AP_WRAP> sigmaL = 1.1704;
static const ap_ufixed<18, 2, AP_TRN, AP_WRAP> IL = 2.0973;
static const ap_ufixed<16, 0, AP_TRN, AP_WRAP> Rs = 0.0462;
static const ap_ufixed<16, 11, AP_TRN, AP_WRAP> Rp = 1.7722e3;

static const ap_ufixed<16, 11> Rtot = 1.7722962e+03; // Rp + Rs + Rmos
static const ap_ufixed<16, 10> Rprod = 5.248664e+02; // Rp * (Rs + Rmos)
static const ap_ufixed<16, 0> R1 = 0.296150496739766; // Rprod / Rtot
static const ap_ufixed<16, 0> R2 = 0.999832872180169; // Rp / Rtot
static const ap_ufixed<16, 0> R3 = 0.999973928444981; // Rp / (Rs + Rp)
static const ap_ufixed<16, 0> R4 = 0.046198795494158; // Rs * R3
static const ap_ufixed<16, 0> Rpar = 5.643193727116144e-04; // 1 / (Rs + Rp)

static const ap_ufixed<16, 0> iC = 1.515151515151515e-03; // IOUT / C
static const ap_ufixed<32, 0> RC1 = 1.710058705186710e-06; // 1 / (C * (Rs + Rp))
static const ap_ufixed<16, 0> RC2 = 0.003030224025591; // Rp * RC1

// capacitance
static const ap_ufixed<9, 9, AP_TRN, AP_WRAP> invC = 330;

// MOS
static const ap_ufixed<2, 0, AP_TRN, AP_WRAP> Rmos = 250e-3;

// diode
static const ap_ufixed<7, 0, AP_TRN, AP_WRAP> vD = 0.7;

// PWM period (1/f, with f = 50 kHz)
static const ap_ufixed<5, 5, AP_TRN, AP_WRAP> T = 20;

// duty cycle constraints
static const data_u DMIN = 0.2;
static const data_u DMAX = 0.8;

// current constraints
static const data_x IMIN = -2.5;
static const data_x IMAX = 2.5;

// BOOST CONVERTER DYNAMICS:
// x = [iL; vOut]
// switch ON  -->  dx/dt = A0 x + b
// switch OFF -->  dx/dt = A1 x + b
// constant matrices elements
// static data_mat A0[NX][NX] = { { 0, 0 }, { 0, 0 } };
// static data_mat A1[NX][NX] = { { 0, -invL }, { invC, 0 } };
// static data_mat b[NX] = { 0, 0 };

// BOOST CONVERTER DYNAMICS (discrete time):
// switching system --> during the k-th time step,
// iL oscillates between iL_(min,k) and iL_(max,k),
// vOut oscillates between vOut_(min,k) and vOut_(max,k)
// x_k = [iL_(min,k); vOut_(max,k)]
// x_(k+1/2) = [iL_(max,k); vOut_(min,k)]
// switch ON  -->  x_(k+1/2) = Ad0 x_k + bd0
// switch OFF -->  x_(k+1) = Ad1 x_(k+1/2) + bd1
// constant matrices elements
// static data_mat Ad0[NX][NX] = { { 1, 0 }, { 0, 0 } };
// static data_mat Ad1[NX][NX] = { { 0, 0 }, { 0, 0 } };
// static data_mat bd0[NX] = { 0, 0 };
// static data_mat bd1[NX] = { 0, 0 };

// OTHER CONSTANTS

// pi value
static const ap_ufixed<32, 2, AP_TRN, AP_WRAP> pi = M_PI;

#endif
