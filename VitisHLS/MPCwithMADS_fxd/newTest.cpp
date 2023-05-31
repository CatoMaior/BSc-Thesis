#include <math.h>
#include <stdio.h>
#include "boostParams.h"
#include "myLib.h"

int newTest() {
	int fail = 0;

	// float x[NX] = {0, 0};
	// float par[NP] = {3, 0.5};
	// float ref[NREF] = {5};
	// float uOpt[NU];
	
	// data_in x_fxd[NX];
	// data_in par_fxd[NP];
	// data_in ref_fxd[NREF];
	// data_out uOpt_fxd[NU];
	// // TODO choose right type
	// data_u lastD_fxd = 0.5;
	
	// int simStep = 100;

	// // time for the switch to be ON during a PWM period
	// float timeOn;
	// float timeOn2;

	// // time for the switch to be OFF during a PWM period
	// float timeOff;
	// float timeOff2;

	// float d;
	// float vL;
	// float L;
	// float iLMin[simStep + 1];
	// float vOutMax[simStep + 1];
	// float iLMax[simStep];
	// float vOutMin[simStep];
	// float iLAvg[simStep];
	// float vOutAvg[simStep];

	// float Af[N][N] = {0};
	// float bf[N] = {0};
	// float Adf[N][N];
	// float bdf[N];
	
	// // file su cui scrivo stato e controllo del sistema ad ogni passo
	// FILE *fp;
	// // sequenza dello stato ad ogni passo
	// float xSeq[simStep * NX + NX];
	// // sequenza dello stato ad ogni passo
	// float xPeakSeq[simStep * NX];
	// // sequenza del controllo ad ogni passo
	// float uSeq[simStep * NU];

	// double error[simStep];

	// iLMin[0] = x[0];
	// vOutMax[0] = x[1];

	// bf[1] = -iout / invC; // TODO error here

	// xSeq[0] = x[0];
	// xSeq[1] = x[1];
	
	// // integrate the system along the control horizon
	// for (int i = 0; i < simStep; i++) {

	// 	if (i == simStep / 2) {
	// 		ref[0] = 7;
	// 	}

	// 	for (int j = 0; j < NX; j++) {
	// 		x_fxd[j] = x[j];
	// 	}
	// 	for (int j = 0; j < NP; j++) {
	// 		par_fxd[j] = par[j];
	// 	}
	// 	for (int j = 0; j < NREF; j++) {
	// 		ref_fxd[j] = ref[j];
	// 	}

	// 	MPCwithMADS(x_fxd, lastD_fxd, par_fxd, ref_fxd, uOpt_fxd);

	// 	d = uOpt_fxd[0].to_float();

	// 	if ((d < DMIN.to_float()) || (d > DMAX.to_float())) {
	// 		fail = 1;
	// 		break;
	// 	}

	// 	// discretize the system model
	// 	timeOn = d * T.to_float();
	// 	timeOff = T.to_float() - timeOn;

	// 	// ON phase
	// 	for (int j = 0; j < N_POINTS * d; j++) {
	// 		vL = par[0] - Rs.to_float() * iLMax[j];
	// 		L = varL(iLMax[i] - vL / Rp.to_float());

	// 		// discretize the system model step by step
	// 		Af[0][0] = (-Rp * (Rs + Rmos)).to_float() / (L * (Rp + Rs + Rmos).to_float());
	// 		bf[0] = Rp.to_float() * par[0] / (L * (Rp + Rs + Rmos).to_float());
	// 		Adf[0][0] = 1 + Af[0][0] * d * T.to_float() / (N_POINTS * d);
	// 		bdf[0] = bf[0] * d * T.to_float() / (N_POINTS * d);
	// 		bdf[0] = bf[1] * d * T.to_float() / (N_POINTS * d);

	// 		// predict system behavior
	// 		iLMax[i] = Af[0][0] * iLMin[i] + bf[0];
	// 		vOutMin[i] = Af[1][1] * vOutMax[i];
	// 	}

	// 	iLMin[i + 1] = iLMax[i];
	// 	vOutMax[i + 1] = vOutMin[i];

	// 	// OFF phase
	// 	for (int j = 0; j < N_POINTS * (1 - d); j++) {
	// 		vL = par[0] - vOutMin[i] - vD.to_float() - Rs.to_float() * iLMin[i];
	// 		L = varL(iLMin[i + 1] - vL / Rp.to_float());

	// 		// discretize the system model step by step
	// 		Af[0][0] = (-Rs * Rp).to_float() / L;
	// 		Af[0][1] = -Rp.to_float() / L;
	// 		bf[0] = Rp.to_float() * (par[0] - vD.to_float()) / L;
	// 		Adf[0][0] = 1 + Af[0][0] * (1 - d) * T.to_float() / (N_POINTS * (1 - d));
	// 		Adf[0][1] = Af[0][1] * (1 - d) * T.to_float() / (N_POINTS * (1 - d));
	// 		Adf[1][0] = Af[1][0] * (1 - d) * T.to_float() / (N_POINTS * (1 - d));
	// 		Adf[1][1] = 1 + Af[1][1] * (1 - d) * T.to_float() / (N_POINTS * (1 - d));
	// 		bf[0] = bf[0] * (1 - d) * T.to_float() / (N_POINTS * (1 - d));
	// 		bf[1] = bf[1] * (1 - d) * T.to_float() / (N_POINTS * (1 - d));

	// 		// predict the system behavior
	// 		iLMin[i + 1] = Adf[0][0] * iLMax[i] + Adf[0][1] * vOutMin[i] + bf[0];
	// 		vOutMax[i + 1] = Adf[1][0] * iLMax[i] + Adf[1][1] * vOutMin[i] + bf[1];
	// 	}

	// 	x[0] = iLMin[i + 1];
	// 	x[1] = vOutMax[i + 1];

	// 	// salvo lo stato attuale in xSeq
	// 	for (int j = i * NX; j < (i + 1) * NX; j++) {
	// 		xSeq[NX + j] = x[j - (i * NX)];
	// 	}
	// 	// salvo il controllo attuale in uSeq
	// 	for (int j = i * NU; j < (i + 1) * NU; j++) {
	// 		uSeq[j] = d;
	// 	}
	// 	// salvo lo stato attuale in xSeq
	// 	for (int j = i * NX; j < (i + 1) * NX; j += 2) {
	// 		xPeakSeq[j] = iLMax[i];
	// 		xPeakSeq[j + 1] = vOutMin[i];
	// 	}

	// 	error[i] = fabs(x[1] - ref[0]);

	// 	// check violation
	// 	if (iLMax[i] > IMAX.to_float() + 0.5f) {
	// 		fail = 1;
	// 		break;
	// 	}
	// 	if (iLMin[i+1] < IMIN.to_float() - 0.5f) {
	// 		fail = 1;
	// 		break;
	// 	}

	// 	lastD_fxd = uOpt_fxd[0];
	// }

	// // scrivo sul file xSeq.dat la sequenza di stati ottenuta durante la simulazione
	// fp = fopen("xSeq.dat", "w");
	// for (int i = 0; i < simStep * NX + NX; i++) {
	// 	fprintf(fp, "%f\n", xSeq[i]);
	// }
	// fclose(fp);

	// // scrivo sul file uSeq.dat la sequenza di controlli ottenuta durante la simulazione
	// fp = fopen("uSeq.dat", "w");
	// for (int i = 0; i < simStep * NU; i++) {
	// 	fprintf(fp, "%f\n", uSeq[i]);
	// }
	// fclose(fp);

	// // scrivo sul file xSeq.dat la sequenza di stati ottenuta durante la simulazione
	// fp = fopen("xPeakSeq.dat", "w");
	// for (int i = 0; i < simStep * NX; i++) {
	// 	fprintf(fp, "%f\n", xPeakSeq[i]);
	// }
	// fclose(fp);
	
	return fail;
}
