#include "boostParams.h"
#include "myLib.h"
#include <math.h>
#include <stdio.h>

#define SIM_STEP 1200
#define TIME_STEP 70.f
#define N_POINTS_TEST 1000

int newTest() {
	int fail = 0;

	float x[NX] = {0, 0}; // {current through conservative inductor, output voltage}
	float par[NP] = {vin, iout};
	float ref[NREF] = {5};

	data_in x_fxd[NX];
	data_in par_fxd[NP];
	data_in ref_fxd[NREF];
	data_out uOpt_fxd[NU] = {0.5};

	float d;
	float L;
	float iL; // current through real inductor

	float A[N][N];
	float b[N];
	float Ad[N][N];
	float bd[N];

	FILE *iFp = fopen("seq/iSeq.dat", "w");
	FILE *vFp = fopen("seq/vSeq.dat", "w");
	FILE *uFp = fopen("seq/uSeq.dat", "w");
	FILE *LFp = fopen("seq/LSeq.dat", "w");
	FILE *cFp = fopen("seq/cSeq.dat", "w"); // empty cSeq file
	fclose(cFp);

	// integrate the system along the control horizon
	for (int k = 0; k < SIM_STEP; k++) {

		printf("Step %d\t", k);
		printf("d = %f\t", d);

		// compute vin increase
		// par[0] = vin * (1 - exp(-k / TIME_STEP));

		if (k == SIM_STEP / 2) {
			ref[0] = 7;
		}

		for (int j = 0; j < NX; j++) {
			x_fxd[j] = x[j];
		}
		for (int j = 0; j < NP; j++) {
			par_fxd[j] = par[j];
		}
		for (int j = 0; j < NREF; j++) {
			ref_fxd[j] = ref[j];
		}

		//uOpt_fxd[0] is passed as lastD
		// MPCwithMADS(x_fxd, uOpt_fxd[0], par_fxd, ref_fxd, uOpt_fxd);

		// d = uOpt_fxd[0];
		d = 0.7; // TODO bookmark

		// write this cycle duty cycle to file
		fprintf(uFp, "%f\n", d);

		if ((d < DMIN) || (d > DMAX)) {
			fail = k + 1;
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

		int nOn = N_POINTS_TEST * d;

		for (int j = 0; j < nOn; j++) {
			// discretize the system model step by step
			L = varL(x[0]);

			// other A entries already set to their constant values
			A[0][0] = (-Rp * (Rs + Rmos)) / (L * (Rp + Rs + Rmos));
			// other b entry already set to their constant value
			b[0] = Rp * par[0] / (L * (Rp + Rs + Rmos));
			// other Ad entries already set to their constant values
			Ad[0][0] = 1 + A[0][0] * T / N_POINTS_TEST;
			bd[0] = b[0] * T / N_POINTS_TEST;
			bd[1] = b[1] * T / N_POINTS_TEST;

			// predict system behavior
			x[0] = Ad[0][0] * x[0] + bd[0];
			x[1] = Ad[1][1] * x[1] + bd[1];
		}

		iL = G1(x[0]);

		// write state after on phase to file
		fprintf(iFp, "%f\n", iL);
		fprintf(vFp, "%f\n", x[1]);
		fprintf(LFp, "%e\n", L);

		if (iL > IMAX + 0.5f) {
			fail = k + 1;
			printf("iL\' out of bounds: %f\n", iL);
			break;
		}

		// OFF phase
		// setting constant matrix entries
		A[1][0] = Rp / (invC * (Rs + Rp));
		A[1][1] = -1 / (invC * (Rs + Rp));
		b[1] = (par[0] - vD - iout * (Rs + Rp)) / (invC * (Rs + Rp));
		for (int j = 0; j < N_POINTS_TEST - nOn; j++) {
			L = varL(x[0]);

			// other A entries already set to their constant values
			A[0][0] = (-Rs * Rp) / (L * (Rs + Rp));
			A[0][1] = -Rp / (L * (Rs + Rp));
			// other b entry already set to their constant value
			b[0] = Rp * (par[0] - vD) / (L * (Rs + Rp));
			Ad[0][0] = 1 + A[0][0] * T / N_POINTS_TEST;
			Ad[0][1] = A[0][1] * T / N_POINTS_TEST;
			Ad[1][0] = A[1][0] * T / N_POINTS_TEST;
			Ad[1][1] = 1 + A[1][1] * T / N_POINTS_TEST;
			bd[0] = b[0] * T / N_POINTS_TEST;
			bd[1] = b[1] * T / N_POINTS_TEST;

			// predict the system behavior
			x[0] = Ad[0][0] * x[0] + Ad[0][1] * x[1] + bd[0];
			x[1] = Ad[1][0] * x[0] + Ad[1][1] * x[1] + bd[1];
		}

		iL = G0(x[0], x[1]);

		// write state after off phase to file
		fprintf(iFp, "%f\n", iL);
		fprintf(vFp, "%f\n", x[1]);
		fprintf(LFp, "%e\n", L);

		if (iL > IMAX + 0.5f) {
			fail = k + 1;
			printf("iL out of bounds: %f\n", iL);
			// break;
		}

	}

	printf("Simulation returned %d\n", fail);

	fclose(iFp);
	fclose(vFp);
	fclose(uFp);
	fclose(LFp);

	return fail;
}
