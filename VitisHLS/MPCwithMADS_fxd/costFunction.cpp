#include "boostParams.h"
#include "hls_math.h"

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
#pragma HLS UNROLL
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
	b1[1] = (vIn - vD - iout * (Rs + Rp)) / (C * (Rs + Rp));

	// TODO choose right type
	data_mat vL;
	data_mat L;

	// iL_(min,k) is the current measured current
	iLMin[0] = x[0];

	// vOut_(max,k) is the current measured voltage
	vOutMax[0] = x[1];

	// NEW integrate the system along the control horizon
	for (int i = 0; i < HORC; i++) {
#pragma HLS PIPELINE

		dOn = dList[i + 1];
		dOff = 1 - dOn;

		iLMax[i] = iLMin[i];
		vOutMin[i] = vOutMax[i];

		// discretize the system model
		// ON phase
		for (int j = 0; j < N_POINTS * dOn; j++) {
			vL = vIn - Rs * iLMax[j];
			L = Lnom; // TODO return right value (function of i - vL/Rp, Lparams)

			// discretize the system model step by step
			A0[0][0] = -Rp * (Rs + Rmos) / (L * (Rp + Rs + Rmos));
			b0[0] = Rp * vIn / (L * (Rp + Rs + Rmos));
			Ad0[0][0] = 1 + A0[0][0] * dOn * T / (N_POINTS * dOn);
			bd0[0] = b0[0] * dOn * T / (N_POINTS * dOn);
			bd0[0] = b0[1] * dOn * T / (N_POINTS * dOn);

			// predict system behavior
			iLMax[i] = Ad0[0][0] * iLMin[i] + bd0[0];
			vOutMin[i] = Ad0[1][1] * vOutMax[i];
		}

		iLMin[i + 1] = iLMax[i];
		vOutMax[i + 1] = vOutMin[i];

		// OFF phase
		for (int j = 0; j < N_POINTS * dOff; j++) {
			vL = vIn - vOutMin[i] - vD - Rs * iLMin[i];
			L = Lnom; // TODO return right value (function of i - vL/Rp, Lparams)

			// discretize the system model step by step
			A1[0][0] = -Rs * Rp / L;
			A1[0][1] = -Rp / L;
			b1[0] = Rp * (vIn - vD) / L;
			Ad1[0][0] = 1 + A1[0][0] * dOff * T / (N_POINTS * dOff);
			Ad1[0][1] = A1[0][1] * dOff * T / (N_POINTS * dOff);
			Ad1[1][0] = A1[1][0] * dOff * T / (N_POINTS * dOff);
			Ad1[1][1] = 1 + A1[1][1] * dOff * T / (N_POINTS * dOff);
			bd1[0] = b1[0] * dOff * T / (N_POINTS * dOff);
			bd1[1] = b1[1] * dOff * T / (N_POINTS * dOff);

			// predict the system behavior
			iLMin[i + 1] = Ad1[0][0] * iLMax[i] + Ad1[0][1] * vOutMin[i] + bd1[0];
			vOutMax[i + 1] = Ad1[1][0] * iLMax[i] + Ad1[1][1] * vOutMin[i] + bd1[1];
		}

		iLAvg[i] = (iLMax[i] + iLMin[i + 1]) >> 1;
		vOutAvg[i] = (vOutMin[i] + vOutMax[i + 1]) >> 1;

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
#pragma HLS PIPELINE

		iLMax[i] = iLMin[i];
		vOutMin[i] = vOutMax[i];

		// discretize the system model
		// ON phase
		for (int j = 0; j < N_POINTS * dOn; j++) {
			vL = vIn - Rs * iLMax[j];
			L = Lnom; // TODO return right value (function of i - vL/Rp, Lparams)

			// discretize the system model step by step
			A0[0][0] = -Rp * (Rs + Rmos) / (L * (Rp + Rs + Rmos));
			b0[0] = Rp * vIn / (L * (Rp + Rs + Rmos));
			Ad0[0][0] = 1 + A0[0][0] * dOn * T / (N_POINTS * dOn);
			bd0[0] = b0[0] * dOn * T / (N_POINTS * dOn);
			bd0[0] = b0[1] * dOn * T / (N_POINTS * dOn);

			// predict system behavior
			iLMax[i] = Ad0[0][0] * iLMin[i] + bd0[0];
			vOutMin[i] = Ad0[1][1] * vOutMax[i];
		}

		iLMin[i + 1] = iLMax[i];
		vOutMax[i + 1] = vOutMin[i];

		// OFF phase
		for (int j = 0; j < N_POINTS * dOff; j++) {
			vL = vIn - vOutMin[i] - vD - Rs * iLMin[i];
			L = Lnom; // TODO return right value (function of i - vL/Rp, Lparams)

			// discretize the system model step by step
			A1[0][0] = -Rs * Rp / L;
			A1[0][1] = -Rp / L;
			b1[0] = Rp * (vIn - vD) / L;
			Ad1[0][0] = 1 + A1[0][0] * dOff * T / (N_POINTS * dOff);
			Ad1[0][1] = A1[0][1] * dOff * T / (N_POINTS * dOff);
			Ad1[1][0] = A1[1][0] * dOff * T / (N_POINTS * dOff);
			Ad1[1][1] = 1 + A1[1][1] * dOff * T / (N_POINTS * dOff);
			bd1[0] = b1[0] * dOff * T / (N_POINTS * dOff);
			bd1[1] = b1[1] * dOff * T / (N_POINTS * dOff);

			// predict the system behavior
			iLMin[i + 1] = Ad1[0][0] * iLMax[i] + Ad1[0][1] * vOutMin[i] + bd1[0];
			vOutMax[i + 1] = Ad1[1][0] * iLMax[i] + Ad1[1][1] * vOutMin[i] + bd1[1];
		}

		iLAvg[i] = (iLMax[i] + iLMin[i + 1]) >> 1;
		vOutAvg[i] = (vOutMin[i] + vOutMax[i + 1]) >> 1;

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
