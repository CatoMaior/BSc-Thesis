#include "boostParams.h"
#include "hls_math.h"

using namespace hls;

// TODO choose right type
data_mat varL(data_mat i) {
	data_mat x1 = Lsat / Lnom;
	data_mat x2 = sigmaL;
	data_mat x3 = IL;
	data_mat alpha = x2 * (abs(i) - x3);
	data_mat gamma = x1 + (1 - x1) / 2 * (1 - 2 / pi * atan(alpha));
	return Lnom * gamma;
}
