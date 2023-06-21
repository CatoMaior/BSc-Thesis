#include "boostParams.h"
#include "myLib.h"
#include <math.h>
#include <stdio.h>

#define td() to_double()

#define SIM_STEPS 750
#define TC 50.f
#define N_POINTS_TEST 38000
#define REF1 5
#define REF2 7
#define V_IN 3
#define I_OUT 0.5
#define I_MARGIN 0.1

int newTest() {
	int fail = 0;

	double x[NX] = {0, 0}; // {current through conservative inductor, output voltage}
	double par[NP] = {V_IN, I_OUT};
	double ref[NREF] = {REF1};

	data_x x_fxd[NX];
	data_par par_fxd = {V_IN, I_OUT};
	data_x ref_fxd[NREF];
	data_u uOpt_fxd[NU] = {0.5};

	double d;
	double L;
	double iL; // current through real inductor

	double A[N][N];
	double b[N];
	double Ad[N][N];
	double bd[N];

	FILE *iFp = fopen("seq/iSeq.dat", "w");
	FILE *vFp = fopen("seq/vSeq.dat", "w");
	FILE *uFp = fopen("seq/uSeq.dat", "w");
	FILE *LFp = fopen("seq/LSeq.dat", "w");
	FILE *cFp = fopen("seq/cSeq.dat", "w"); // empty cSeq file
	fclose(cFp);

	// integrate the system along the control horizon
	for (int k = 0; k < SIM_STEPS; k++) {

		printf("Step: %3d%9s%f", k, "Time: ", k * T);
		printf("%5s %8f", "d:", d);

		// compute vin increase
		par[0] = V_IN * (1 - exp(-k / TC));

		if (k == 400) {
			ref[0] = REF2;
		}
		par_fxd.vIn = par[0];
		for (int j = 0; j < NX; j++) {
			x_fxd[j] = x[j];
		}
		
		for (int j = 0; j < NREF; j++) {
			ref_fxd[j] = ref[j];
		}

		//uOpt_fxd[0] is passed as lastD
		MPCwithMADS(x_fxd, uOpt_fxd[0], par_fxd, ref_fxd, uOpt_fxd);

		d = uOpt_fxd[0];
		// d = 0.2;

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
		b[1] = -I_OUT / invC.td();
		Ad[0][1] = 0;
		Ad[1][0] = 0;
		Ad[1][1] = 1;

		int nOn = floor(N_POINTS_TEST * d);
		double tStep = d * T.td() / nOn;
		for (int j = 0; j < nOn; j++) {
			// discretize the system model step by step
			L = varL(x[0]);

			// other A entries already set to their constant values
			A[0][0] = (-Rp * (Rs + Rmos)).td() / (L * (Rp + Rs + Rmos).td());
			// other b entry already set to their constant value
			b[0] = Rp.td() * par[0] / (L * (Rp + Rs + Rmos).td());
			// other Ad entries already set to their constant values
			Ad[0][0] = 1 + A[0][0] * tStep;
			bd[0] = b[0] * tStep;
			bd[1] = b[1] * tStep;

			// predict system behavior
			x[0] = Ad[0][0] * x[0] + bd[0];
			x[1] = Ad[1][1] * x[1] + bd[1];
		}

		iL = G1(x[0], par[0]);

		// write state after on phase to file
		fprintf(iFp, "%f\n", iL);
		fprintf(vFp, "%f\n", x[1]);
		fprintf(LFp, "%e\n", L);

		if (iL > IMAX.td() + I_MARGIN) {
			fail = k + 1;
			printf("%21s %f", "iL\' out of bounds:", iL);
			// break;
		}

		// OFF phase
		// setting constant matrix entries
		A[1][0] = Rp / (invC * (Rs + Rp));
		A[1][1] = -1 / (invC * (Rs + Rp));
		b[1] = (par[0] - vD.td() - I_OUT * (Rs + Rp).td()) / (invC * (Rs + Rp)).td();
		int nOff = N_POINTS_TEST - nOn;
		tStep = (1 - d) * T.td() / nOff;
		for (int j = 0; j < nOff; j++) {
			L = varL(x[0]);

			// other A entries already set to their constant values
			A[0][0] = (-Rs * Rp).td() / (L * (Rs + Rp).td());
			A[0][1] = -Rp.td() / (L * (Rs + Rp).td());
			// other b entry already set to their constant value
			b[0] = Rp.td() * (par[0] - vD.td()) / (L * (Rs + Rp).td());
			Ad[0][0] = 1 + A[0][0] * tStep;
			Ad[0][1] = A[0][1] * tStep;
			Ad[1][0] = A[1][0] * tStep;
			Ad[1][1] = 1 + A[1][1] * tStep;
			bd[0] = b[0] * tStep;
			bd[1] = b[1] * tStep;

			// predict the system behavior
			double oldX0 = x[0];
			x[0] = Ad[0][0] * x[0] + Ad[0][1] * x[1] + bd[0];
			x[1] = Ad[1][0] * oldX0 + Ad[1][1] * x[1] + bd[1];
		}

		iL = G0(x[0], x[1], par[0]);

		// write state after off phase to file
		fprintf(iFp, "%f\n", iL);
		fprintf(vFp, "%f\n", x[1]);
		fprintf(LFp, "%e\n", L);

		if (iL > IMAX.td() + I_MARGIN) {
			fail = k + 1;
			printf("%20s %f", "iL out of bounds:", iL);
			// break;
		}

		printf("\n");

	}

	printf("Simulation returned %d\n", fail);

	fclose(iFp);
	fclose(vFp);
	fclose(uFp);
	fclose(LFp);

	return 0;
}
