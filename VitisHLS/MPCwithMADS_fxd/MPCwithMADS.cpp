#include "myLib.h"

void MPCwithMADS(data_x x[NX], data_u lastD, data_par par, data_x ref[NREF], data_u uOpt[NU]) {
#pragma HLS ARRAY_PARTITION variable=uOpt dim=1 complete
// #pragma HLS ARRAY_PARTITION variable=par dim=1 complete // ASK par is now a struct
#pragma HLS ARRAY_PARTITION variable=ref dim=1 complete
#pragma HLS ARRAY_PARTITION variable=x dim=1 complete
// ASK add pragma for lastD?

	// internal copies of input
	data_x x_int[NX];
	data_x ref_int[NREF];
	data_par par_int;

	// flag for the initialization
	static bool firstCall = true;

	// optimum
	static data_u optimum[N];

	// internal copy of the parameters
	par_int.iOut = par.iOut;
	par_int.vIn = par.vIn;

	// internal copy of the current state
	//	for (int i = 0; i < NX; i++) {
	//		x_int[i] = x[i];
	//	}
	x_int[0] = (Rtot*x[0] - par_int.vIn)/Rp;
	x_int[1] = x[1];

	// internal copy of the reference
	for (int i = 0; i < NREF; i++) {
		ref_int[i] = ref[i];
	}

	// initialization for the first call
	if (firstCall) {
		for (int i = 0; i < N; i++) {
			optimum[i] = startingPoint[i];
		}
		lastD = optimum[0];
		firstCall = false;
	}

	// run MADS algorithm to solve the optimization problem
	MADS(optimum, x_int, lastD, par_int, ref_int);

	// select the first NU elements of the optimum as the current input
	for (int i = 0; i < NU; i++) {
		uOpt[i] = optimum[i];
	}

	shiftOpt(optimum);
}
