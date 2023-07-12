#include "boostParams.h"
#include "myLib.h"
#include <math.h>
#include <stdio.h>

#define td() to_float()

#define SIM_STEPS 200
#define TC 60.0
#define N_POINTS_TEST 20
#define REF1 5
#define REF2 7
#define V_IN 3
#define I_OUT 0.5
#define I_MARGIN 0.1
#define D_MARGIN 0.01

int newTest() {

	data_meshSize msh;
	data_dir dir;
	data_rand rv;
	data_meshExp mshe;
	mshe.td();
	msh.td();
	dir.td();
	rv.td();

	int fail = 0;

	float x[NX] = {0, 0}; // {current through conservative inductor, output voltage}
	float par[NP] = {V_IN, I_OUT};
	float ref[NREF] = {REF1};

	data_x x_fxd[NX];
	data_par par_fxd = {V_IN, I_OUT};
	data_x ref_fxd[NREF];
	data_u uOpt_fxd[NU] = {0.5};

	uOpt_fxd[0].td();

	float d;
	float L;
	float iL = 0; // current through real inductor

	float A[N][N];
	float b[N];
	float Ad[N][N];
	float bd[N];

	float A0on;
	float A1on;
	float A0aoff;
	float A1aoff;
	float A0boff;
	float A1boff;
	float b0on;
	float b0off;
	float b1on;
	float b1off;

	float tL;

	FILE *iFp = fopen("iSeq.dat", "w");
	FILE *vFp = fopen("vSeq.dat", "w");
	FILE *uFp = fopen("uSeq.dat", "w");
	FILE *LFp = fopen("LSeq.dat", "w");
	FILE *cFp = fopen("cSeq.dat", "w"); // empty cSeq file
	FILE *vinFp = fopen("vinSeq.dat", "w");
	fclose(cFp);

	x[0] = iL * (Rtot/Rp).td();

	fprintf(iFp, "%f\n", x[0]);
	fprintf(vFp, "%f\n", x[1]);
	fprintf(LFp, "%e\n", varL(x[0]).td());

	// integrate the system along the control horizon
	for (int k = 0; k < SIM_STEPS; k++) {

		printf("Step: %3d%9s%f", k, "Time: ", k * T);
		printf("%5s %8f %s %f", "d:", d, "vout:", x[1]);

		// compute vin increase
		par[0] = V_IN * (1 - exp(-k / TC));

		if (k == 400) {
			ref[0] = REF2;
		}
		par_fxd.vIn = par[0];
//		for (int j = 0; j < NX; j++) {
//			x_fxd[j] = x[j];
//		}
		x_fxd[0] = iL;
		x_fxd[1] = x[1];
		
		for (int j = 0; j < NREF; j++) {
			ref_fxd[j] = ref[j];
		}

		//uOpt_fxd[0] is passed as lastD
		MPCwithMADS(x_fxd, uOpt_fxd[0], par_fxd, ref_fxd, uOpt_fxd);

		d = uOpt_fxd[0];
//		d = 0.5;

		// write this cycle duty cycle to file
		fprintf(uFp, "%f\n", d);

		if ((d < DMIN.td() - D_MARGIN) || (d > DMAX.td() + D_MARGIN)) {
			fail = k + 1;
			printf("d out of bounds: %f\n", d);
			break;
		}

		// ON phase
		// setting constant matrix entries
//		A[0][1] = 0;
//		A[1][0] = 0;
//		A[1][1] = 0;
//		b[1] = -I_OUT / invC.td();
//		Ad[0][1] = 0;
//		Ad[1][0] = 0;
//		Ad[1][1] = 1;

		int nOn = floor(N_POINTS_TEST * d);
		float tStep = d * T.td() / nOn;
		for (int j = 0; j < nOn; j++) {
			// discretize the system model step by step
			L = varL(x[0]).td();

			tL = tStep / L;
			A0on = 1 - tL * R1.td();
			b0on = tL * R2.td() * par[0];

			b1on = - tStep * iC.td();

			// predict system behavior
			x[0] = A0on * x[0] + b0on;
			x[1] = x[1] + b1on;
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
			L = varL(x[0]).td();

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
			A0aoff = 1 - tL * R4.td();
			A0boff = - tL * R3.td();
			b0off = tL * (R3.td() * (par[0] - vD.td()));

			A1aoff = tStep * RC2.td();
			A1boff = 1 + tStep * RC1.td();
			b1off = tStep * (par[0] - vD.td()) * RC1.td() - iC.td();

			// predict the system behavior
			float oldX0 = x[0];
			x[0] = A0aoff * x[0] + A0boff * x[1] + b0off;
			if (x[0] < 0)
				x[0] = 0;

			x[1] = A1aoff * oldX0 + A1boff * x[1] + b1off;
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
