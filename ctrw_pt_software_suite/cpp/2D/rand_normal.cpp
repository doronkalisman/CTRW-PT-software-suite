/*
 * normDis.cpp
 *
 *  Created on: Jan 26, 2016
 *      Author: Alonn
 */

#include <iostream>
#include <stdlib.h>
#include <math.h>
#include <time.h>
#include <stdio.h>
#include "Functions.h"

using namespace std;

double rand_normal(double mean, double stddev, long *idum) { //Box muller method
	static double n2 = 0.0;
	static int n2_cached = 0;
	if (!n2_cached) {
		double x, y, r;
		do {
			x = 2.0 * ran1(idum) - 1;
			y = 2.0 * ran1(idum)  - 1;

			r = x * x + y * y;
		} while (r == 0.0 || r > 1.0);
		{
			double d = sqrt(-2.0 * log(r) / r);
			double n1 = x * d;
			n2 = y * d;
			double result = n1 * stddev + mean;
			n2_cached = 1;
			return result;
		}
	} else {
		n2_cached = 0;
		return n2 * stddev + mean;
	}
}


