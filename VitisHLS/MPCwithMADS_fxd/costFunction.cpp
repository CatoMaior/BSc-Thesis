#include "boostParams.h"
//#include "hls_math.h"
#include "myLib.h"

void costFunction(data_cost cost[2], data_u point[N], data_x x[NX], data_u lastD, data_x par[NP], data_x ref[NREF]) {

	// cost function computed in the current point
	data_cost costFunction = 0;

	// constraints violation function computed in the current point
	data_cost violFunction = 0;

	// input voltage
	data_x vIn = par[0];

	// output current
	data_x iout = par[0];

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
	data_u dOn2;
	data_u dOff;
	data_u dOff2;

	// every iL_(min,k), for k = 0,...,HORP
	data_x iLMin[HORP + 1];

	// every vOut_(max,k), for k = 0,...,HORP
	data_x vOutMax[HORP + 1];

	// every iL_(max,k), for k = 0,...,HORP-1
	data_x iLMax[HORP];

	// every vOut_(min,k), for k = 0,...,HORP-1
	data_x vOutMin[HORP];

	// iL_(avg,k), for k = for k = 1,...,HORP
	data_x iLAvg[HORP];

	// vOut_(avg,k), for k = for k = 1,...,HORP
	data_x vOutAvg[HORP];

	data_u dList[N + 1];
	dList[0] = lastD;

	for (int i = 0; i < N; i++) {
//#pragma HLS UNROLL
		dList[i + 1] = point[i];
	}

	data_x vErr;
	data_u deltaU;

	data_mat A0[NX][NX], Ad0[NX][NX];
	data_mat A1[NX][NX], Ad1[NX][NX];
	data_mat b0[NX], bd0[NX];
	data_mat b1[NX], bd1[NX];

	A0[NX][NX] = {0};
	b0[1] = -iout / invC; // ERROR

	A1[1][0] = Rp / (invC * (Rs + Rp));
	A1[1][1] = -1 / (invC * (Rs + Rp));
	b1[1] = (vIn - vD - iout * (Rs + Rp)) / (invC * (Rs + Rp));

	// TODO choose right type
	data_mat vL;
	data_mat L;

	// iL_(min,k) is the current measured current
	iLMin[0] = x[0];

	// vOut_(max,k) is the current measured voltage
	vOutMax[0] = x[1];

	// NEW integrate the system along the control horizon
	for (int i = 0; i < HORC; i++) {
//#pragma HLS PIPELINE

		dOn = dList[i + 1];
		dOff = 1 - dOn;

		iLMax[i] = iLMin[i];
		vOutMin[i] = vOutMax[i];

		// ON phase
		// setting constant matrix entries
		A0[0][1] = 0;
		A0[1][0] = 0;
		A0[1][1] = 0;
		b0[1] = -iout / invC;
		Ad0[0][1] = 0;
		Ad0[1][0] = 0;
		Ad0[1][1] = 1;
		for (int j = 0; j < N_POINTS * dOn; j++) {
			vL = vIn - Rs * iLMax[i];
			L = varL(iLMax[i] - vL / Rp);

			// other Af entries already set to their constant values
			A0[0][0] = (-Rp * (Rs + Rmos)) / (L * (Rp + Rs + Rmos));
			// other b0 entry already set to their constant value
			b0[0] = Rp * par[0] / (L * (Rp + Rs + Rmos));
			// other Ad0 entries already set to their constant values
			Ad0[0][0] = 1 + A0[0][0] * T / N_POINTS;
			bd0[0] = b0[0] * T / N_POINTS;
			bd0[1] = b0[1] * T / N_POINTS;

			// predict system behavior
			iLMax[i] = Ad0[0][0] * iLMax[i] + bd0[0];
			vOutMin[i] = Ad0[1][1] * vOutMin[i] + bd0[1];
		}

		iLMin[i + 1] = iLMax[i];
		vOutMax[i + 1] = vOutMin[i];

		// OFF phase
		// setting constant matrix entries
		A1[1][0] = Rp / (invC * (Rs + Rp));
		A1[1][1] = -1 / (invC * (Rs + Rp));
		b1[1] = (par[0] - vD - iout * (Rs + Rp)) / (invC * (Rs + Rp));
		for (int j = 0; j < N_POINTS * dOff; j++) {
			vL = vIn - vOutMin[i] - vD - Rs * iLMin[i];
			L = varL(iLMin[i + 1] - vL / Rp);

			// other A1 entries already set to their constant values
			A1[0][0] = (-Rs * Rp) / (L * (Rs + Rp));
			A1[0][1] = -Rp / (L * (Rs + Rp));
			// other bf entry already set to their constant value
			b1[0] = Rp * (par[0] - vD) / (L * (Rs + Rp));
			Ad1[0][0] = 1 + A1[0][0] * dOff * T / (N_POINTS * dOff);
			Ad1[0][1] = A1[0][1] * dOff * T / (N_POINTS * dOff);
			Ad1[1][0] = A1[1][0] * dOff * T / (N_POINTS * dOff);
			Ad1[1][1] = 1 + A1[1][1] * dOff * T / (N_POINTS * dOff);
			bd1[0] = b1[0] * dOff * T / (N_POINTS * dOff);
			bd1[1] = b1[1] * dOff * T / (N_POINTS * dOff);

			// predict the system behavior
			iLMin[i + 1] = Ad1[0][0] * iLMin[i] + Ad1[0][1] * vOutMax[i] + bd1[0];
			vOutMax[i + 1] = Ad1[1][0] * iLMin[i] + Ad1[1][1] * vOutMax[i] + bd1[1];
		}

		// iLAvg[i] = (iLMax[i] + iLMin[i + 1]) >> 1;
		iLAvg[i] = (iLMax[i] + iLMin[i + 1]) / 2;
		// vOutAvg[i] = (vOutMin[i] + vOutMax[i + 1]) >> 1;
		vOutAvg[i] = (vOutMin[i] + vOutMax[i + 1]) / 2;

		// add cost terms for current prediction and duty cycle
		vErr = vOutAvg[i] - vOutRef;
		costFunction += vErr * vErr * Q[1][1];
		deltaU = dOn - dList[i];
		costFunction += deltaU * deltaU * R;

		// add violation terms for current prediction
		if (iLMax[i] > IMAX)
			violFunction += iLMax[i] - IMAX;
		if (iLMin[i + 1] < IMIN)
			violFunction += IMIN - iLMin[i + 1];
	}

	// if the prediction horizon is longer than the control horizon, use the
	// last predicted control for the rest of the horizon
	dOn = dList[N];
	dOff = 1 - dOn;

	for (int i = HORC; i < HORP; i++) {
//#pragma HLS PIPELINE

		iLMax[i] = iLMin[i];
		vOutMin[i] = vOutMax[i];

		// ON phase
		// setting constant matrix entries
		A0[0][1] = 0;
		A0[1][0] = 0;
		A0[1][1] = 0;
		b0[1] = -iout / invC;
		Ad0[0][1] = 0;
		Ad0[1][0] = 0;
		Ad0[1][1] = 1;
		for (int j = 0; j < N_POINTS * dOn; j++) {
			vL = vIn - Rs * iLMax[i];
			L = varL(iLMax[i] - vL / Rp);

			// other Af entries already set to their constant values
			A0[0][0] = (-Rp * (Rs + Rmos)) / (L * (Rp + Rs + Rmos));
			// other b0 entry already set to their constant value
			b0[0] = Rp * par[0] / (L * (Rp + Rs + Rmos));
			// other Ad0 entries already set to their constant values
			Ad0[0][0] = 1 + A0[0][0] * T / N_POINTS;
			bd0[0] = b0[0] * T / N_POINTS;
			bd0[1] = b0[1] * T / N_POINTS;

			// predict system behavior
			iLMax[i] = Ad0[0][0] * iLMax[i] + bd0[0];
			vOutMin[i] = Ad0[1][1] * vOutMin[i] + bd0[1];
		}

		iLMin[i + 1] = iLMax[i];
		vOutMax[i + 1] = vOutMin[i];

		// OFF phase
		// setting constant matrix entries
		A1[1][0] = Rp / (invC * (Rs + Rp));
		A1[1][1] = -1 / (invC * (Rs + Rp));
		b1[1] = (par[0] - vD - iout * (Rs + Rp)) / (invC * (Rs + Rp));
		for (int j = 0; j < N_POINTS * dOff; j++) {
			vL = vIn - vOutMin[i] - vD - Rs * iLMin[i];
			L = varL(iLMin[i + 1] - vL / Rp);

			// other A1 entries already set to their constant values
			A1[0][0] = (-Rs * Rp) / (L * (Rs + Rp));
			A1[0][1] = -Rp / (L * (Rs + Rp));
			// other bf entry already set to their constant value
			b1[0] = Rp * (par[0] - vD) / (L * (Rs + Rp));
			Ad1[0][0] = 1 + A1[0][0] * T / N_POINTS;
			Ad1[0][1] = A1[0][1] * T / N_POINTS;
			Ad1[1][0] = A1[1][0] * T / N_POINTS;
			Ad1[1][1] = 1 + A1[1][1] * T / N_POINTS;
			bd1[0] = b1[0] * T / N_POINTS;
			bd1[1] = b1[1] * T / N_POINTS;

			// predict the system behavior
			iLMin[i + 1] = Ad1[0][0] * iLMin[i] + Ad1[0][1] * vOutMax[i] + bd1[0];
			vOutMax[i + 1] = Ad1[1][0] * iLMin[i] + Ad1[1][1] * vOutMax[i] + bd1[1];
		}

		// TODO switch to fxd calculation
		// iLAvg[i] = (iLMax[i] + iLMin[i + 1]) >> 1;
		// vOutAvg[i] = (vOutMin[i] + vOutMax[i + 1]) >> 1;
		iLAvg[i] = (iLMax[i] + iLMin[i + 1]) / 2;
		vOutAvg[i] = (vOutMin[i] + vOutMax[i + 1]) / 2;

		// add cost terms for current prediction and duty cycle
		vErr = vOutAvg[i] - vOutRef;
		costFunction += vErr * vErr * Q[1][1];

		// add violation terms for current prediction
		if (iLMax[i] > IMAX)
			violFunction += iLMax[i] - IMAX;
		if (iLMin[i + 1] < IMIN)
			violFunction += IMIN - iLMin[i + 1];
	}

	for (int i = 0; i < N; i++) {
		if ((dList[i] < DMIN) || (dList[i] > DMAX)) {
			violFunction = 500;
			break;
		}
	}

	cost[0] = costFunction;
	cost[1] = violFunction;
}
