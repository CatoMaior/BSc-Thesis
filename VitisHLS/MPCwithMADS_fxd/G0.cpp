#include "boostParams.h"

data_x G0(data_x i, data_x v, ap_ufixed<18, 2, AP_TRN, AP_WRAP> vIn) {
	return (Rp * i + vIn - vD - v) / (Rs + Rp);
}