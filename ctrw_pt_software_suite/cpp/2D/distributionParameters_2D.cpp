#include <iostream>
#include <cmath>
#include <cstdio>

using namespace std;

// Function declarations
double gammq(double a, double x);
double normtpow(double beta, double tau1, double tau2, double (*gammq)(double, double));

void distributionParameters_2D(
    int timeMode, int spaceMode, int angleMode, double velocityPsi,
    double diffusivityPsi, double beta, double tau, double sigma,
    double* lambdaS, double* lambdaT, double* tau1, double* normalize,
    double epsilon, double* deltaT, double gammaPar1, double gammaPar2, double* tau2) 
{
    // Convert input parameters to consistent units (mm and sec)
    double sigmaSquared = pow(sigma, 2.0);
    double velocity_mmPerSec  = velocityPsi * (10.0 / 60.0);  // Convert cm/min to mm/sec
    double diffusivity_mm2PerSec = diffusivityPsi * (100.0 / 60.0);  // Convert cm²/min to mm²/sec

    const double PI = 3.14159265359;

    /* === 1.a Calculations for Fickian Flow === */
    /*     Exponential Spatial & Temporal Distributions, Normal Angular Distribution */
    if (timeMode == 1 && spaceMode == 1 && angleMode == 1) {
        *lambdaS = (3.0 * velocity_mmPerSec * (1.0 + exp(-2.0 * sigmaSquared))) /
                   (2.0 * diffusivity_mm2PerSec * exp(-0.5 * sigmaSquared));

        *lambdaT = (velocity_mmPerSec * (*lambdaS)) / (2.0 * exp(-0.5 * sigmaSquared));
    }

    /* === 1.b Non-Fickian Flow (Uniform Angular Distribution) === */
    else if (timeMode == 2 && spaceMode == 1 && angleMode == 0) {
        *lambdaS = 1.5 * (velocity_mmPerSec / diffusivity_mm2PerSec) * ((0.5 * PI + 1) / sqrt(2));
        *tau1 = 0.9 * 4 * sqrt(2) / (PI * velocity_mmPerSec * (*lambdaS));

        /*
        // Refactored commented-out version:
        // *lambdaS = (3.0 * velocity_mmPerSec * (PI + 2)) / (8.0 * sqrt(2.0) * diffusivity_mm2PerSec);
        // *tau1 = (64.0 * (beta - 1) * diffusivity_mm2PerSec) /
        //         (3.0 * velocity_mmPerSec * velocity_mmPerSec * PI * (PI + 2.0));
        // *tau2 = (*tau1) / tau;
        // *normalize = normtpow(beta, *tau1, *tau2, gammq);
        */
    }

    /* === 1.c Non-Fickian Flow (Normal Angular Distribution) === */
    else if (timeMode == 2 && spaceMode == 1 && angleMode == 1) {
        *lambdaS = (3.0 * velocity_mmPerSec * (1.0 + exp(-2.0 * sigmaSquared))) /
                   (4.0 * diffusivity_mm2PerSec * exp(-sigmaSquared / 2));

        *tau1 = (8 * beta * diffusivity_mm2PerSec * exp(sigmaSquared + tau) *
                pow((1.0 / tau), -1.0 - beta) * gammaPar1) /
                (3 * (1 + exp(2 * sigmaSquared)) * ((velocity_mmPerSec * velocity_mmPerSec)) *
                (-tau + exp(tau) * pow(tau, beta) * (beta + tau) * gammaPar2));

        *tau2 = (*tau1) / tau;
        *normalize = (normtpow(beta, tau, gammaPar1, gammq)) * (1.0 / *tau1);

        /*
        // Refactored commented-out version:
        // *lambdaS = 1.5 * (velocity_mmPerSec / diffusivity_mm2PerSec) * 
        //            (exp(0.5 * sigmaSquared) + exp(-1.5 * sigmaSquared));
        // *tau1 = 0.9 * 0.5 * (4.0 / 3.0) * (diffusivity_mm2PerSec /
        //         (velocity_mmPerSec * velocity_mmPerSec)) /
        //         (exp(sigmaSquared) + exp(-sigmaSquared));
        // *normalize = normtpow(beta, *tau1, *tau2, gammq);
        */
    }

    /* === 2: Pure Diffusion === */
    
    /* 2.1 Fickian Diffusion */
    else if ((timeMode == 1) && (spaceMode == 1) && (angleMode == 2)) {
        int dimension = 2;
        *deltaT = (epsilon * epsilon) / (2 * dimension * diffusivityPsi);  // Mean time step (sec)
        *lambdaS = 1 / epsilon;
        *lambdaT = 1 / (*deltaT);
    }

    /* 2.2 Non-Fickian Diffusion */
    else if ((timeMode == 2) && (spaceMode == 1) && (angleMode == 2)) {
        *tau1 = 0.025;  // Mean time step for non-Fickian flow (arbitrary value!!!)

        /*
        // Refactored commented-out version:
        // *tau2 = (*tau1) / tau;
        // *normalize = normtpow(beta, *tau1, *tau2, gammq);
        */
    }
}
