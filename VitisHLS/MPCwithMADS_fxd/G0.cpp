#include "boostParams.h"

float G0(float i, float v) {
	return (Rp * i + vin - vD - v) / (Rs + Rp);
}