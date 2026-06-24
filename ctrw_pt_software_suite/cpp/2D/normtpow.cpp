/*
 * normtpow.cpp
 *
 *  Created on: Jan 17, 2016
 *      Author: alonnissan
 */


#include <math.h>
#include "nr.h"
//#include "nrutil.h"

/*--------------------------------------------------------------------*/
/*                                                                    */
/*        Normalization of the truncated power-law distribution       */
/*                                                                    */
/*--------------------------------------------------------------------*/

double normtpow(double beta,double Tau,double gamma_par_1, double (*gammq)(double,double))
{

//     double eps = tau1/tau2;
//     double exeps = exp(log(eps)*beta+eps);
    double norm = 0.0;
//     double TAU2 = 1/Tau;
//     double TAU2_POW = pow(TAU2,-1.0);
//     
//     if (beta>0.0 && beta<1.0){
// 
// 	norm=tau1/beta*(1.0-exeps*gammq(1.0-beta,eps));
// 
//   }

//     if (beta>1.0 && beta<2.0){

// 	norm=tau1/beta*(1.0-eps/(beta-1.0)+exeps/(beta-1.0)*gammq(2.0-beta,eps));
// 	norm=(pow(eps,-beta)) * (exp(-(tau1/tau2)))/ (gammq(-beta,eps));
    norm = 1 / (((exp(Tau)) * pow(Tau,beta)) * ((gamma_par_1)));
//   }
// // 
//     if (beta>2.0 && beta<3.0){
// 
// 	norm=tau1/beta*(1.0-eps/(beta-1.0)+eps*eps/((beta-1.0)*(beta-2.0))
// 			-exeps/((beta-1.0))*(beta-2.0)*gammq(3.0-beta,eps));
// 
//     }

    return norm;

}

