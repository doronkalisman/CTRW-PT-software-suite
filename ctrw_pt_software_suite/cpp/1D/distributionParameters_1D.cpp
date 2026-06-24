#include <iostream>
#include <cmath>
#include <cstdio>

using namespace std;

// Function declarations
double gammq(double a, double x);
double normtpow(double beta, double tau1, double tau2, double (*gammq)(double, double));

void distributionParameters_1D(
    int timeMode, int spaceMode, double vPsi,
    double dPsi, double beta, double tau,
    double* lambdaS, double* lambdaT, double* tau1,
    double* normalize, double epsilon, double* deltaT,
    double gammaPar1, double gammaPar2, double* tau2) 
{
    // Convert input parameters to consistent units (mm and sec)
    double velocity_mmPerSec  = vPsi * (10.0 / 60.0);  // Convert cm/min to mm/sec
    double diffusivity_mm2PerSec = dPsi * (100.0 / 60.0);  // Convert cm²/min to mm²/sec

    const double PI = 3.14159265359;
    double sigmaSquared = (PI / 4.0) * (PI / 4.0);
    double angleMode = 1;  // Placeholder for potential future use

    /* === Case 1: Fickian Flow (Exponential Spatial & Temporal Distributions) === */
    if (timeMode == 1 && spaceMode == 1) {
        *lambdaS = velocity_mmPerSec / diffusivity_mm2PerSec;
		
		 // *lambdaT = (3.0 * (velocity_mmPerSec * velocity_mmPerSec)) / (4.0 * diffusivity_mm2PerSec);
        *lambdaT = (velocity_mmPerSec * velocity_mmPerSec) / diffusivity_mm2PerSec;
    }

    /* === Case 2: Non-Fickian Flow === */
    else if (timeMode == 2 && spaceMode == 1) {
        *lambdaS = velocity_mmPerSec / diffusivity_mm2PerSec;

        *tau1 = (beta * diffusivity_mm2PerSec * exp(tau) * pow(1.0 / tau, -1.0 - beta) * gammaPar1) /
                ((velocity_mmPerSec * velocity_mmPerSec) * (-tau + exp(tau) * pow(tau, beta) * (beta + tau) * gammaPar2));

        *tau2 = (*tau1) / tau;
        tau = *tau1 / *tau2;
        *normalize = (normtpow(beta, tau, gammaPar1, gammq)) * (1.0 / *tau1);
    }

    /*
    // === Case 3: Pure Diffusion ===
    
    // 3.1 Fickian Diffusion (2D)
    else if ((timeMode == 1) && (spaceMode == 1) && (angleMode == 2)) {
        int dimension = 2;
        *deltaT = (epsilon * epsilon) / (2 * dimension * diffusivityPsi); // Mean time step (sec)
        *lambdaS = 1 / epsilon;
        *lambdaT = 1 / (*deltaT);
    }

    // 3.2 Non-Fickian Diffusion (2D)
    else if ((timeMode == 2) && (spaceMode == 1) && (angleMode == 2)) {
        *tau1 = 0.025; // Arbitrary mean time step for non-Fickian flow (sec)
        *normalize = normtpow(beta, *tau1, tau2, gammq);
    }
    */
}
