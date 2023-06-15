#include "boostParams.h"

double G0(double i, double v) {
	return (Rp * i + vin - vD - v) / (Rs + Rp);
}