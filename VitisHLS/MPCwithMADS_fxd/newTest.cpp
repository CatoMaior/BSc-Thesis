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

	data_in x_fxd[NX];
	data_in par_fxd[NP];
	data_in ref_fxd[NREF];
	data_out uOpt_fxd[NU] = {0.5};

	float d;
	float vL;
	float L;
	// BOOKMARK manage i and iL

	float A[N][N];
	float b[N];
	float Ad[N][N];
	float bd[N];

	FILE *iFp = fopen("iSeq.dat", "w");
	FILE *vFp = fopen("vSeq.dat", "w");
	FILE *uFp = fopen("uSeq.dat", "w");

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

		// uOpt_fxd[0] is passed as lastD
		MPCwithMADS(x_fxd, uOpt_fxd[0], par_fxd, ref_fxd, uOpt_fxd);

		d = uOpt_fxd[0];

		// write this cycle duty cycle to file
		fprintf(uFp, "%f\n", d);

		if ((d < DMIN) || (d > DMAX)) {
			fail = i + 1;
			printf("d out of bounds: %f\n", d);
			break;
		}

		// ON phase
		// setting constant matrix entries
		A[0][1] = 0;
		A[1][0] = 0;
		A[1][1] = 0;
		b[1] = -iout / invC;
		Ad[0][1] = 0;
		Ad[1][0] = 0;
		Ad[1][1] = 1;

		int nOn = N_POINTS * d;

		for (int j = 0; j < nOn; j++) {
			// discretize the system model step by step
			vL = par[0] - Rs * x[0];
			L = varL(x[0] - vL / Rp);

			// other A entries already set to their constant values
			A[0][0] = (-Rp * (Rs + Rmos)) / (L * (Rp + Rs + Rmos));
			// other b entry already set to their constant value
			b[0] = Rp * par[0] / (L * (Rp + Rs + Rmos));
			// other Ad entries already set to their constant values
			Ad[0][0] = 1 + A[0][0] * T / N_POINTS;
			bd[0] = b[0] * T / N_POINTS;
			bd[1] = b[1] * T / N_POINTS;

			// predict system behavior
			x[0] = Ad[0][0] * x[0] + bd[0];
			x[1] = Ad[1][1] * x[1] + bd[1];
		}

		// write state after on phase to file
		fprintf(iFp, "%f\t", x[0]);
		fprintf(vFp, "%f\t", x[1]);

		if (x[0] > IMAX + 0.5f) {
			fail = i + 1;
			printf("i\' out of bounds: %f\n", x[0]);
			break;
		}

		// OFF phase
		// setting constant matrix entries
		A[1][0] = Rp / (invC * (Rs + Rp));
		A[1][1] = -1 / (invC * (Rs + Rp));
		b[1] = (par[0] - vD - iout * (Rs + Rp)) / (invC * (Rs + Rp));
		for (int j = 0; j < N_POINTS - nOn; j++) {
			// discretize the system model step by step
			vL = par[0] - x[1] - vD - Rs * x[0];
			L = varL(x[0] - vL / Rp);

			// other A entries already set to their constant values
			A[0][0] = (-Rs * Rp) / (L * (Rs + Rp));
			A[0][1] = -Rp / (L * (Rs + Rp));
			// other b entry already set to their constant value
			b[0] = Rp * (par[0] - vD) / (L * (Rs + Rp));
			Ad[0][0] = 1 + A[0][0] * T / N_POINTS;
			Ad[0][1] = A[0][1] * T / N_POINTS;
			Ad[1][0] = A[1][0] * T / N_POINTS;
			Ad[1][1] = 1 + A[1][1] * T / N_POINTS;
			bd[0] = b[0] * T / N_POINTS;
			bd[1] = b[1] * T / N_POINTS;

			// predict the system behavior
			x[0] = Ad[0][0] * x[0] + Ad[0][1] * x[1] + bd[0];
			x[1] = Ad[1][0] * x[0] + Ad[1][1] * x[1] + bd[1];
		}

		// write state after off phase to file
		fprintf(iFp, "%f\n", x[0]);
		fprintf(vFp, "%f\n", x[1]);

		if (x[0] > IMAX + 0.5f) {
			fail = i + 1;
			printf("i out of bounds: %f\n", x[0]);
			break;
		}

	}

	printf("Simulation returned %d\n", fail);

	fclose(iFp);
	fclose(vFp);
	fclose(uFp);

	return fail;
}
