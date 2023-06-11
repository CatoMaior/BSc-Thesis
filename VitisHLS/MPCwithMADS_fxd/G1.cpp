#include "boostParams.h"

float G1(float i) {
	return (Rp * i + vin) / (Rs + Rp + Rmos);
}