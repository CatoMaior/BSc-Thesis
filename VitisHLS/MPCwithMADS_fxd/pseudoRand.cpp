#include <math.h>
#include "myLib.h"

void pseudoRand(data_rand randomVector[N]) {

	data_rand v[N];

	// TODO restore fxd
	// static ap_uint<25> R1 = 37027;
	// static ap_uint<25> R2 = 317217;

	static int R1 = 37027;
	static int R2 = 317217;

	// TODO restore fxd
	// static ap_ufixed<45, 25, AP_TRN, AP_WRAP> R1shift;
	// static ap_ufixed<45, 25, AP_TRN, AP_WRAP> R2shift;

	static double R1shift;
	static double R2shift;

	// TODO restore fxd
	// R1.to_double();
	// R1shift.to_double();
	// v[0].to_double(); // TODO restore

	// TODO restore fxd
	// ap_uint<5> a = 27;
	// ap_uint<21> m = 1048576; // 2^20
	
	int a = 27;
	int m = 1048576; // 2^20

	R1 = a * R1;
	R1 = R1 % m;
	R1shift = R1;
	// v[0] = (R1shift >> 19) - 1;
	v[0] = pow(2, -19) * R1shift - 1;

	R2 = a * R2;
	R2 = R2 % m;
	R2shift = R2;
	// v[1] = (R2shift >> 19) - 1;
	v[1] = pow(2, -19) * R2shift - 1;

	for (int i = 0; i < N; i++) {
		randomVector[i] = v[i];
	}

}
