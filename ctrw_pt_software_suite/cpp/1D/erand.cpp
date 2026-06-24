/*
 * erand.cpp
 *
 *  Created on: Jan 18, 2016
 *      Author: alonnissan
 */

#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <time.h>

//double erand(long *idum,double y)
//{
//	double ran1(long *idum);
//	double dum;
//
//	do
//	  dum=ran1(idum);
//	while (dum == 0.0);
//	return -(log(dum)/y);
//}


double erand(long *idum, double y)				//y is the (mean value)^-1 for the exponentially
{
	double ran1(long *idum);
	double u; // uniformly distributed random number
	double x; // exponentially distributed random number

	//u= urand(); // ensure u is on the interval [0,1)
	u=ran1(idum);
	x=log(1-u)/(-y); //convert to exponential distribution
return x;
}



