#include "boostParams.h"

data_x G1(data_x i, ap_ufixed<18, 2, AP_TRN, AP_WRAP> vIn) {
	return (Rp * i + vIn) / (Rs + Rp + Rmos);
}