#include "boostParams.h"

float G1(float v, float i) {
	return (Rp * i + vin) / (Rs + Rp + Rmos);
}