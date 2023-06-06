#include "boostParams.h"

float G0(float v, float i) {
	return (Rp * i + vin - vD - v) / (Rs + Rp);
}