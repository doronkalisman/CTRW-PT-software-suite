/*
 * tpowdev.cpp
 *
 *  Created on: Jan 17, 2016
 *      Author: alonnissan
 */


#include <math.h>
#include <stdio.h>

/*====================================================================*/
/*                      tpowdev.c                                     */
/*   Routine for the generation of truncated power-law                */
/*   distributed random numbers using a combination of                */
/*   the transformation and the rejection method,                     */
/*   see e.g., Numerical Recipes                                      */
/*                                                                    */
/*         P(x) \propto  (x/tau1 +  1)^(-1-beta)*exp(-x/tau_2)         */
/*                                                                    */
/*              see Eq. (16) in Dentz et al. (2004)                   */
/*====================================================================*/

//double urand(void);
double ran1(long *);

double tpowdev(long *idum, double beta, double tau1, double tau2, double N) //double tpowdev(double beta, double tau1, double tau2, double N)
{
	double x = 0.0, dum = 0.0, dum2 = 0.0, f = 0.0, p =0.0;

	do{

		do
		{
			dum = 1./N*tau1/beta*ran1(idum);
		} while (dum == 1.0);

	x = (pow(dum*N*beta/tau1,-1./beta) - 1.)*tau1;

	f=1./N*exp(-log(1.0+x/tau1)*(beta+1.0));

	dum2 = f*ran1(idum);

	p = 1./N*pow(1. + x/tau1,-1. - beta)*exp(-x/tau2);

  } while(dum2 > p);



  return x;

}


