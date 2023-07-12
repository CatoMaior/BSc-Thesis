#include "hls_math.h"
#include "boostParams.h"
#include "math.h"

using namespace hls;

data_mat varL(data_mat i) {
	data_mat x1 = Lsat / Lnom;
	data_mat x2 = sigmaL;
	data_mat x3 = IL;
	data_mat alpha = x2 * (abs(i) - x3);
	data_mat atanalpha = atan(alpha);
	data_mat tmp2 = 0.6366;
	data_mat tmp = atanalpha * tmp2;
	data_mat gamma = x1 + (1 - x1) / 2 * (1 - tmp);

	return Lnom * gamma;
}
