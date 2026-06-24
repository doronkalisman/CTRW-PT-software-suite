/*
 * gammaq.cpp
 *
 *  Created on: Jan 17, 2016
 *      Author: alonnissan
 */

#include <math.h>
#include "nr.h"
#include "nrutil.h"
#include "Functions.h"

double gammq(double a, double x)
{
	void gcf(double *gammcf, double a, double x, double *gln);
	void gser(double *gamser, double a, double x, double *gln);
	//void nrerror(char error_text[]);
	double gamser,gammcf, gln;

	if (x < 0.0 || a <= 0.0)
	{printf("Error.\n");}// nrerror("Invalid arguments in routine gammq");
	if (x < (a+1.0)) {
		gser(&gamser,a,x,&gln);
		return (1.0-gamser)*exp(gln);

	} else {
		gcf(&gammcf,a,x,&gln);
		return gammcf*exp(gln);

	}

}
/* (C) Copr. 1986-92 Numerical Recipes Software */



