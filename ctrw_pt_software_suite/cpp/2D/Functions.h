/*
 * Functions.h
 *
 *  Created on: Jan 11, 2016
 *      Author: alonnissan
 */

#ifndef FUNCTIONS_H_
#define FUNCTIONS_H_
#include <vector>
#include <iostream>
#include "mex.h"
#include "matrix.h" //isNaN/isinf


double ran1(long *idum);
double gasdev(long *idum);
double tpowdev(long *idum, double beta, double tau1, double tau2, double N); //double tpowdev(double beta, double tau1, double tau2, double N)
double normtpow(double beta,double tau1,double tau2,double (*gammq)(double, double));
double gammq(double a, double x);
void gser(double *gamser, double a, double x, double *gln);
void gcf(double *gammcf, double a, double x, double *gln);
double gamdev(int ia);
double gammln(double xx);
double erand(long *idum, double y);
double rand_normal(double mean, double stddev, long *idum);

void distributionParameters_2D(int Time, int Space, int Angle, double v_psi,
		double d_psi, double beta, double Tau, double sigma, double *lamda_s,
		double *lamda_t, double *tau1, double *normalize, double epsilon,
		double *deltaT, double gamma_par_1, double gamma_par_2,double *tau2);

#endif /* FUNCTIONS_H_ */
