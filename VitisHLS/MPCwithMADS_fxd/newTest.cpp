#include "boostParams.h"
#include "myLib.h"
#include <math.h>
#include <stdio.h>

#define SIM_STEP 400
#define TIME_STEP 70.f

int newTest() {
	int fail = 0;

	float x[NX] = {0, 0};
	float par[NP] = {vin, iout};
	float ref[NREF] = {5};
	float uOpt[NU];

	data_in x_fxd[NX];
	data_in par_fxd[NP];
	data_in ref_fxd[NREF];
	data_out uOpt_fxd[NU];
	// TODO choose right type
	data_u lastD_fxd = 0.5;

	// time for the switch to be ON during a PWM period
	float timeOn;
	float timeOn2;

	// time for the switch to be OFF during a PWM period
	float timeOff;
	float timeOff2;

	float d;
	float vL;
	float L;
	// TODO check if assignment is necessary
	float iLMin[SIM_STEP + 1] = {0};
	float vOutMax[SIM_STEP + 1] = {0};
	float iLMax[SIM_STEP] = {0};
	float vOutMin[SIM_STEP] = {0};
	float iLAvg[SIM_STEP] = {0};
	float vOutAvg[SIM_STEP] = {0};

	float Af[N][N];
	float bf[N];
	float Adf[N][N];
	float bdf[N];

	// sequenza della corrente di stato ad ogni passo
	float iSeq[2 * SIM_STEP + 1];
	// sequenza della tensione stato ad ogni passo
	float vSeq[2 * SIM_STEP + 1];
	// sequenza del controllo ad ogni passo
	float uSeq[SIM_STEP * NU];

	double error[SIM_STEP];

	iLMin[0] = x[0];
	vOutMax[0] = x[1];

	iSeq[0] = x[0];
	vSeq[1] = x[1];

	// integrate the system along the control horizon
	for (int i = 0; i < SIM_STEP; i++) {

		// par[0] = vin * (1 - exp(-i / TIME_STEP));

		// if (i == SIM_STEP / 2) {
		// 	ref[0] = 7;
		// }

		for (int j = 0; j < NX; j++) {
			x_fxd[j] = x[j];
		}
		for (int j = 0; j < NP; j++) {
			par_fxd[j] = par[j];
		}
		for (int j = 0; j < NREF; j++) {
			ref_fxd[j] = ref[j];
		}

		MPCwithMADS(x_fxd, lastD_fxd, par_fxd, ref_fxd, uOpt_fxd);

		d = uOpt_fxd[0];

		if ((d < DMIN) || (d > DMAX)) {
			fail = i + 1;
			printf("d out of bounds: %f\n", d);
			break;
		}

		timeOn = d * T;
		timeOff = T - timeOn;

		// ON phase
		// setting constant matrix entries
		Af[0][1] = 0;
		Af[1][0] = 0;
		Af[1][1] = 0;
		bf[1] = -iout / invC;
		Adf[0][1] = 0;
		Adf[1][0] = 0;
		Adf[1][1] = 1;

		iLMax[i] = x[0];
		vOutMin[i] = x[1];
		int nOn = N_POINTS * d;

		for (int j = 0; j < nOn; j++) {
			// discretize the system model step by step
			// BOOKMARK check state variables i
			vL = par[0] - Rs * iLMax[i];
			L = varL(iLMax[i] - vL / Rp);

			// other Af entries already set to their constant values
			Af[0][0] = (-Rp * (Rs + Rmos)) / (L * (Rp + Rs + Rmos));
			// other bf entry already set to their constant value
			bf[0] = Rp * par[0] / (L * (Rp + Rs + Rmos));
			// other Adf entries already set to their constant values
			Adf[0][0] = 1 + Af[0][0] * T / N_POINTS;
			bdf[0] = bf[0] * T / N_POINTS;
			bdf[1] = bf[1] * T / N_POINTS;

			// predict system behavior
			iLMax[i] = Adf[0][0] * iLMax[i] + bdf[0];
			vOutMin[i] = Adf[1][1] * vOutMin[i] + bdf[1];
		}

		iLMin[i + 1] = iLMax[i];
		vOutMax[i + 1] = vOutMin[i];

		// OFF phase
		// setting constant matrix entries
		Af[1][0] = Rp / (invC * (Rs + Rp));
		Af[1][1] = -1 / (invC * (Rs + Rp));
		bf[1] = (par[0] - vD - iout * (Rs + Rp)) / (invC * (Rs + Rp));
		for (int j = 0; j < N_POINTS - nOn; j++) {
			// discretize the system model step by step
			vL = par[0] - vOutMax[i + 1] - vD - Rs * iLMin[i + 1];
			L = varL(iLMin[i + 1] - vL / Rp);

			// other Af entries already set to their constant values
			Af[0][0] = (-Rs * Rp) / (L * (Rs + Rp));
			Af[0][1] = -Rp / (L * (Rs + Rp));
			// other bf entry already set to their constant value
			bf[0] = Rp * (par[0] - vD) / (L * (Rs + Rp));
			Adf[0][0] = 1 + Af[0][0] * T / N_POINTS;
			Adf[0][1] = Af[0][1] * T / N_POINTS;
			Adf[1][0] = Af[1][0] * T / N_POINTS;
			Adf[1][1] = 1 + Af[1][1] * T / N_POINTS;
			bdf[0] = bf[0] * T / N_POINTS;
			bdf[1] = bf[1] * T / N_POINTS;

			// predict the system behavior
			iLMin[i + 1] = Adf[0][0] * iLMin[i + 1] + Adf[0][1] * vOutMax[i + 1] + bdf[0];
			vOutMax[i + 1] = Adf[1][0] * iLMin[i + 1] + Adf[1][1] * vOutMax[i + 1] + bdf[1];
		}

		x[0] = iLMin[i + 1];
		x[1] = vOutMax[i + 1];

		// salvo la corrente attuale in iSeq
		iSeq[2 * i + 1] = iLMax[i];
		iSeq[2 * i + 2] = iLMin[i + 1];

		// salvo il controllo attuale in uSeq
		for (int j = i * NU; j < (i + 1) * NU; j++) {
			uSeq[j] = d;
		}

		// salvo la tensione attuale in vSeq
		vSeq[2 * i + 1] = vOutMin[i];
		vSeq[2 * i + 2] = vOutMax[i + 1];

		error[i] = fabs(x[1] - ref[0]);

		// check violation TODO restore check
		if (iLMax[i] > IMAX + 0.5f) {
			fail = i + 1;
			printf("iLMax out of bounds: %f\n", iLMax[i]);
			break;
		}
		if (iLMin[i + 1] < IMIN - 0.5f) {
			fail = i + 1;
			printf("iLMin out of bounds: %f\n", iLMin[i + 1]);
			break;
		}

		lastD_fxd = uOpt_fxd[0];
	}

	printf("Simulation returned %d\n", fail);

	// scrivo sui file iSeq.dat e vSeq.dat la sequenza di correnti ottenuta durante la simulazione
	FILE *iSeqFp = fopen("iSeq.dat", "w");
	FILE *vSeqFp = fopen("vSeq.dat", "w");
	for (int i = 0; i < 2 * SIM_STEP + 1; i++) {
		fprintf(iSeqFp, "%f\n", iSeq[i]);
		fprintf(vSeqFp, "%f\n", vSeq[i]);
	}
	fclose(iSeqFp);
	fclose(vSeqFp);

	// scrivo sul file uSeq.dat la sequenza di controlli ottenuta durante la simulazione
	FILE *uSeqFp = fopen("uSeq.dat", "w");
	for (int i = 0; i < SIM_STEP * NU; i++) {
		fprintf(uSeqFp, "%f\n", uSeq[i]);
	}
	fclose(uSeqFp);

	return fail;
}
