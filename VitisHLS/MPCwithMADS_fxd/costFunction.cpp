#include "boostParams.h"
#include "hls_math.h"
#include "myLib.h"
#include <stdio.h>

void costFunction(data_cost cost[2], data_u point[N], data_x measured_x[NX], data_u lastD, data_par par, data_x ref[NREF]) {

	// cost function computed in the current point
	data_cost costFunction = 0;

	// constraints violation function computed in the current point
	data_cost violFunction = 0;

	// input voltage
	data_x vIn = par.vIn;

	// output current
	data_x iOut = par.iOut;

	// voltage reference
	data_x vOutRef = ref[0];

	// BOOST CONVERTER DYNAMICS (continuous time):
	// x = [iL; vOut]
	// switch ON  -->  dx/dt = A0 x + b
	// switch OFF -->  dx/dt = A1 x + b

	// BOOST CONVERTER DYNAMICS (discrete time):
	// switching system --> during the k-th time step,
	// iL oscillates between iL_(min,k) and iL_(max,k),
	// vOut oscillates between vOut_(min,k) and vOut_(max,k)
	// x_k = [iL_(min,k); vOut_(max,k)]
	// x_(k+1/2) = [iL_(max,k); vOut_(min,k)]
	// switch ON  -->  x_(k+1/2) = Ad0 x_k + bd0
	// switch OFF -->  x_(k+1) = Ad1 x_(k+1/2) + bd1
	// --> the model must be discretized every time step
	// (depending on the duty cycle in that time step)

	// current duty cycle
	data_u dOn;
	data_u dOff;

	// simulated state
	data_x x[NX] = {measured_x[0], measured_x[1]};

	// simulated iL
	data_x iL;

	// average output voltage
	data_x vOutAvg;

	data_u dList[HORP + 1];
	dList[0] = lastD;

	for (int i = 0; i < HORC; i++) {
		// #pragma HLS UNROLL
		dList[i + 1] = point[i];
	}
	for (int i = HORC; i < HORP; i++) {
		// #pragma HLS UNROLL
		dList[i + 1] = dList[HORC];
	}

	data_x vErr;
	data_u deltaU;

	data_mat A[NX][NX], Ad[NX][NX];
	data_mat b[NX], bd[NX];

	data_mat L;

	data_mat A0on;
	data_mat A1on;
	data_mat A0aoff;
	data_mat A1aoff;
	data_mat A0boff;
	data_mat A1boff;
	data_mat b0on;
	data_mat b0off;
	data_mat b1on;
	data_mat b1off;

	data_mat tL;

//	printf("\t z = [%f %f] \n", point[0].to_float(), point[1].to_float());
//	printf("\t pred: [%f %f]\n", measured_x[0].to_float(), measured_x[1].to_float());

	// integrate the system along the control horizon
	for (int i = 0; i < HORP; i++) {
		// #pragma HLS PIPELINE

		dOn = dList[i + 1];
		dOff = 1 - dOn;

		// ON phase
		// setting constant matrix entries
//		A[0][1] = 0;
//		A[1][0] = 0;
//		A[1][1] = 0;
//		b[1] = -iOut / invC;
//		Ad[0][1] = 0;
//		Ad[1][0] = 0;
//		Ad[1][1] = 1;
		ap_uint<5> nOn = hls::floor(N_POINTS * dOn);
		ap_ufixed<32, 5, AP_TRN, AP_WRAP> tStep = dOn * T / nOn;
		for (int j = 0; j < nOn; j++) {
			L = varL(x[0]);

//			// other A entries already set to their constant values
//			A[0][0] = (-Rp * (Rs + Rmos)) / (L * (Rp + Rs + Rmos));
//			// other b entry already set to their constant value
//			b[0] = Rp * vIn / (L * (Rp + Rs + Rmos));
//			// other Ad entries already set to their constant values
//			Ad[0][0] = 1 + A[0][0] * tStep;
//			bd[0] = b[0] * tStep;
//			bd[1] = b[1] * tStep;


			tL = tStep / L;
			A0on = 1 - tL * R1;
			b0on = tL * R2 * vIn;

			b1on = - tStep * iC;

			// predict system behavior
			x[0] = A0on * x[0] + b0on;
			x[1] = x[1] + b1on;
		}

		iL = G1(x[0], par.vIn);
		vOutAvg = x[1];


//		printf("\t \t [%f %f], iL = %f \n", x[0].to_float(), x[1].to_float(), iL.to_float());


		// add violation term for current prediction
		if (iL < IMIN)
			violFunction += IMIN - iL;
		if (iL > IMAX)
			violFunction += iL - IMAX;

		// OFF phase
		// setting constant matrix entries
//		A[1][0] = Rp / (invC * (Rs + Rp));
//		A[1][1] = -1 / (invC * (Rs + Rp));
//		b[1] = (vIn - vD - iOut * (Rs + Rp)) / (invC * (Rs + Rp));
		ap_uint<5> nOff = N_POINTS - nOn;
		tStep = dOff * T / nOff;
		for (int j = 0; j < nOff; j++) {
			L = varL(x[0]);

			// other A entries already set to their constant values
//			A[0][0] = (-Rs * Rp) / (L * (Rs + Rp));
//			A[0][1] = -Rp / (L * (Rs + Rp));
//			// other b entry already set to their constant value
//			b[0] = Rp * (vIn - vD) / (L * (Rs + Rp));
//			Ad[0][0] = 1 + A[0][0] * tStep;
//			Ad[0][1] = A[0][1] * tStep;
//			Ad[1][0] = A[1][0] * tStep;
//			Ad[1][1] = 1 + A[1][1] * tStep;
//			bd[0] = b[0] * tStep;
//			bd[1] = b[1] * tStep;

			tL = tStep / L;
			A0aoff = 1 - tL * R4;
			A0boff = - tL * R3;
			b0off = tL * R3 * (vIn - vD);

			A1aoff = tStep * RC2;
			A1boff = 1 + tStep * RC1;
			b1off = tStep * ((vIn - vD) * RC1 - iC);

			// predict the system behavior
			data_x oldX0 = x[0];
			x[0] = A0aoff * x[0] + A0boff * x[1] + b0off;
			x[1] = A1aoff * oldX0 + A1boff * x[1] + b1off;
		}

		iL = G0(x[0], x[1], par.vIn);

		// add violation term for current prediction
		if (iL > IMAX)
			violFunction += iL - IMAX;
		if (iL < IMIN)
			violFunction += IMIN - iL;

		// compute average current on real inductor and output voltage
		vOutAvg += x[1];

		vOutAvg >>= 1;


//		printf("\t \t [%f %f], iL = %f, vAvg = %f \n", x[0].to_float(), x[1].to_float(), iL.to_float(), vOutAvg.to_float());


		// add cost terms for current prediction and duty cycle
		vErr = vOutAvg - vOutRef;
		costFunction += vErr * vErr * Q[1][1];

		if (i > HORC) continue;

		deltaU = dOn - dList[i];
		costFunction += deltaU * deltaU * R;
	}

//	for (int i = 1; i < N + 1; i++) {
//		if ((dList[i] < DMIN) || (dList[i] > DMAX)) {
//			violFunction = 500;
//			break;
//		}
//	}

	cost[0] = costFunction;
	cost[1] = violFunction;

//	printf("\t cost = %f, \t viol = %f \n\n", cost[0].to_float(), cost[1].to_float());
}
