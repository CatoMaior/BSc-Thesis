#include "boostParams.h"

double G1(double i) {
	return (Rp * i + vin) / (Rs + Rp + Rmos);
}