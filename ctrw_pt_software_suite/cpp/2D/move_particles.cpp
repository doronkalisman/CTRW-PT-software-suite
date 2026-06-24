#include <iostream>
#include <cmath>
#include <sstream>
#include <string>
#include <memory>
#include <vector>
#include <algorithm>
#include <functional>
#include <cstdlib>
#include <ctime>
#include <fstream>
#include <sys/stat.h>
#include "Functions.h"
#include "matrix.h"
#include <mex.h>

#ifndef CPPONLY

// Compatibility definitions for older MATLAB versions
#ifndef MWSIZE_MAX
typedef int mwSize;
typedef int mwIndex;
typedef int mwSignedIndex;

#if (defined(_LP64) || defined(_WIN64)) && !defined(MX_COMPAT_32)
#define MWSIZE_MAX    281474976710655UL
#define MWINDEX_MAX   281474976710655UL
#define MWSINDEX_MAX  281474976710655L
#define MWSINDEX_MIN -281474976710655L
#else
#define MWSIZE_MAX    2147483647UL
#define MWINDEX_MAX   2147483647UL
#define MWSINDEX_MAX  2147483647L
#define MWSINDEX_MIN -2147483647L
#endif
#define MWSIZE_MIN    0UL
#define MWINDEX_MIN   0UL
#endif

using namespace std;

// Global parameters and variables
vector<double> particle_x_positions; // Stores particle x coordinates
vector<double> particle_y_positions; // Stores particle y coordinates
vector<double> remaining_distances; // Remaining distances to move
vector<double> velocities; // Velocities of particles
vector<double> phi_values; // Angular steps or related parameter
vector<double> velocity_fractions; // Fraction of velocity used in a step
vector<double> velocity_change_modes; // Flags for velocity change behavior
vector<double> parameter_settings; // Parameter settings for particles
vector<double> switch_params_flags; // Flags indicating switching velocity parameters
vector<int> breakthrough_curve; // Data for breakthrough curve analysis

// Default physical and simulation parameters
double delta_t = 0.0; // Mean time step
double epsilon = 0.01; // Mean particle step size in mm

double lambda_s_1 = 0.0; // 1 / mean step size
double lambda_t_1 = 0.0; // 1 / mean step duration
double beta_1, t1_1, t2_1, dist_dt_1, normalize_factor_1; // Parameters for distributions

double lambda_s_2 = 0.0; // Secondary parameters
double lambda_t_2 = 0.0;
double beta_2, t1_2, t2_2, dist_dt_2, normalize_factor_2;

int spatial_dimension_x; // X dimension size
int spatial_dimension_y; // Y dimension size
int number_of_dimensions; // Number of dimensions in data
const double PI = 3.14159265359; // Constant for Pi
long random_seed = -1 * (rand() % 9999 + 1); // Random seed initialization

// Function declarations
void move_particles(vector<double> &x_positions, vector<double> &y_positions, vector<double> &remaining_distances, 
                     vector<double> &velocities, vector<double> &phi_values, long *random_seed, int time_mode, int space_mode, int angle_mode,
                     double epsilon, double lambda_s_1, double lambda_t_1, double beta_1, double t1_1, 
                     double t2_1, double normalize_factor_1, double delta_t,
                     double cell_length, int global_velocity_change, double v_psi_1, 
                     vector<double> &velocity_fractions, vector<double> &velocity_change_modes, vector<double> &switch_params_flags,
                     vector<double> &parameter_settings,
                     double lambda_s_2, double lambda_t_2, double beta_2, double t1_2, double t2_2, double normalize_factor_2, double v_psi_2, double sigma_1, double sigma_2);

// mexFunction is the entry point for MATLAB calls
void mexFunction(int nlhs, mxArray *plhs[], int nrhs, const mxArray *prhs[]) {
    // Parse MATLAB input arguments
    int space_mode = static_cast<int>(mxGetScalar(prhs[0]));
    int time_mode = static_cast<int>(mxGetScalar(prhs[1]));
	int angle_mode = static_cast<int>(mxGetScalar(prhs[2]));
    double cell_length = mxGetScalar(prhs[3]);
    double v_psi_1 = mxGetScalar(prhs[4]);
    double d_psi_1 = mxGetScalar(prhs[5]);
    double beta_1 = mxGetScalar(prhs[6]);
    double sigma_1 = mxGetScalar(prhs[7]);
    double delta_t = mxGetScalar(prhs[8]);
    double t_final = mxGetScalar(prhs[9]);
    int saving_interval = static_cast<int>(mxGetScalar(prhs[10]));
    double btc_location = mxGetScalar(prhs[11]);
    double gamma_par_1_1 = mxGetScalar(prhs[12]);
    double gamma_par_2_1 = mxGetScalar(prhs[13]);
    double tau_pow_1 = mxGetScalar(prhs[14]);
	
    double global_v_change = static_cast<int>(mxGetScalar(prhs[19]));
	
    double v_psi_2 = mxGetScalar(prhs[24]);
    double d_psi_2 = mxGetScalar(prhs[25]);
    double beta_2 = mxGetScalar(prhs[26]);
    double sigma_2 = mxGetScalar(prhs[27]);	
    double gamma_par_1_2 = (double)mxGetScalar(prhs[28]);
    double gamma_par_2_2 = (double)mxGetScalar(prhs[29]);	
    double tau_pow_2 = mxGetScalar(prhs[30]);
	
    double tau_1 = pow(10,tau_pow_1);
    double tau_2 = pow(10,tau_pow_2);

    // Parse particle data from input matrices
    const mwSize *dims = mxGetDimensions(prhs[15]);
    spatial_dimension_y = static_cast<int>(dims[0]);
    spatial_dimension_x = static_cast<int>(dims[1]);
	
    double *positions = mxGetPr(prhs[15]);
    double *dr = mxGetPr(prhs[16]);
    double *iv = mxGetPr(prhs[17]);
    double *phi = mxGetPr(prhs[18]);
    double *vfraction = mxGetPr(prhs[20]);
    double *vchange_mode = mxGetPr(prhs[21]);
    double *params = mxGetPr(prhs[22]);
    double *switch_params = mxGetPr(prhs[23]);

    for (int i = 0; i < spatial_dimension_x; i++) {
			
			// Directly assign x and y coordinates
			particle_x_positions.push_back((double)positions[i * spatial_dimension_y]);     // X is always at index 0
			particle_y_positions.push_back((double)positions[i * spatial_dimension_y + 1]); // Y is always at index 1
			
			remaining_distances.push_back(dr[i]);
			velocities.push_back(iv[i]);
			phi_values.push_back(phi[i]);
			velocity_fractions.push_back(vfraction[i]);
			velocity_change_modes.push_back(vchange_mode[i]);
			parameter_settings.push_back(params[i]);
			switch_params_flags.push_back(switch_params[i]);
    }
	
    // Distribution parameters for the first set
    distributionParameters_2D(time_mode, space_mode, angle_mode, v_psi_1, d_psi_1, beta_1, tau_1, sigma_1,
                               &lambda_s_1, &lambda_t_1, &t1_1, &normalize_factor_1, 
                               epsilon, &dist_dt_1, gamma_par_1_1, gamma_par_2_1, &t2_1);

    // Distribution parameters for the second set
    distributionParameters_2D(time_mode, space_mode, angle_mode, v_psi_2, d_psi_2, beta_2, tau_2, sigma_2,
                               &lambda_s_2, &lambda_t_2, &t1_2, &normalize_factor_2, 
                               epsilon, &dist_dt_2, gamma_par_1_2, gamma_par_2_2, &t2_2);

    // Particle movement simulation
    move_particles(particle_x_positions, particle_y_positions, remaining_distances, velocities, phi_values, &random_seed, 
                   time_mode, space_mode, angle_mode, epsilon, lambda_s_1, lambda_t_1, 
                   beta_1, t1_1, t2_1, normalize_factor_1, delta_t, cell_length, global_v_change, v_psi_1,
                   velocity_fractions, velocity_change_modes, switch_params_flags, parameter_settings,
                   lambda_s_2, lambda_t_2, beta_2, t1_2, t2_2, normalize_factor_2, v_psi_2, sigma_1, sigma_2);

    int newN = particle_x_positions.size();

    // Prepare output for MATLAB
    plhs[0] = mxCreateDoubleMatrix(2, newN, mxREAL);
    plhs[1] = mxCreateDoubleMatrix(newN, 1, mxREAL);
    plhs[2] = mxCreateDoubleMatrix(newN, 1, mxREAL);
    plhs[3] = mxCreateDoubleMatrix(newN, 1, mxREAL);    
    plhs[4] = mxCreateDoubleMatrix(newN, 1, mxREAL);
    plhs[5] = mxCreateDoubleMatrix(newN, 1, mxREAL);
    plhs[6] = mxCreateDoubleMatrix(newN, 1, mxREAL);
	plhs[7] = mxCreateDoubleMatrix(newN, 1, mxREAL);
	
    double *output_positions = mxGetPr(plhs[0]);
    double *output_dr = mxGetPr(plhs[1]);
    double *output_iv = mxGetPr(plhs[2]);
    double *output_phi = mxGetPr(plhs[3]);
    double *output_velocity_fractions = mxGetPr(plhs[4]);
    double *output_velocity_change_modes = mxGetPr(plhs[5]);
    double *output_parameter_settings = mxGetPr(plhs[6]);
    double *output_switch_params_flags = mxGetPr(plhs[7]);
	
	plhs[8] = mxCreateDoubleMatrix(5, 1, mxREAL);	
	double *ctrw_params = mxGetPr(plhs[8]);
	ctrw_params[0] = t1_1;
	ctrw_params[1] = t2_1;
	ctrw_params[2] = lambda_s_1;
	ctrw_params[3] = lambda_t_1;
	ctrw_params[4] = normalize_factor_1;
    
    for (int i = 0; i < newN; i++) {
        output_positions[2 * i] = particle_x_positions[i];  // Store X
        output_positions[2 * i + 1] = particle_y_positions[i];  // Store Y
        output_dr[i] = remaining_distances[i];
        output_iv[i] = velocities[i];
        output_phi[i] = phi_values[i];
        output_velocity_fractions[i] = velocity_fractions[i];
        output_velocity_change_modes[i] = velocity_change_modes[i];
        output_parameter_settings[i] = parameter_settings[i];
        output_switch_params_flags[i] = switch_params_flags[i];
    }

    // Clear global vectors
    particle_x_positions.clear();
	particle_y_positions.clear();
    remaining_distances.clear();
    velocities.clear();
    phi_values.clear();
    velocity_fractions.clear();
    velocity_change_modes.clear();    
    parameter_settings.clear();
	switch_params_flags.clear();
}



    // Implementation of particle movement logic
void move_particles(vector<double> &x_positions, vector<double> &y_positions, vector<double> &remaining_distances, 
                     vector<double> &velocities, vector<double> &phi_values, long *random_seed, int time_mode, int space_mode, int angle_mode,
                     double epsilon, double lambda_s_1, double lambda_t_1, double beta_1, double t1_1, 
                     double t2_1, double normalize_factor_1, double delta_t,
                     double cell_length, int global_velocity_change, double v_psi_1, 
                     vector<double> &velocity_fractions, vector<double> &velocity_change_modes, vector<double> &switch_params_flags,
                     vector<double> &parameter_settings,
                     double lambda_s_2, double lambda_t_2, double beta_2, double t1_2, double t2_2, double normalize_factor_2, double v_psi_2, double sigma_1, double sigma_2) {

    // Particle removal
    int N = x_positions.size();
    int write = 0;    

    // Single pass: keep only valid entries
    for (int read = 0; read < N; read++) {
        if (x_positions[read] <= cell_length) {
            // mexPrintf("%f\n", read);
            // mexPrintf("%f\f", x_positions[read]);
    
            // Copy data forward only if needed
            if (write != read) {
                x_positions[write] = x_positions[read];
                y_positions[write] = y_positions[read];
                remaining_distances[write] = remaining_distances[read];
                velocities[write] = velocities[read];
                phi_values[write] = phi_values[read];
                velocity_fractions[write] = velocity_fractions[read];
                velocity_change_modes[write] = velocity_change_modes[read];
                parameter_settings[write] = parameter_settings[read];
                switch_params_flags[write] = switch_params_flags[read];
            }
    
            write++;
        }
    }
  
    // Resize once at the end (very cheap)
    x_positions.resize(write);
    y_positions.resize(write);
    remaining_distances.resize(write);
    velocities.resize(write);
    phi_values.resize(write);
    velocity_fractions.resize(write);
    velocity_change_modes.resize(write);
    parameter_settings.resize(write);
    switch_params_flags.resize(write);

    int number_of_particles = x_positions.size();

    for (int i = 0; i < number_of_particles; i++) {
        double position = x_positions[i];
		double x_position = x_positions[i];
		double y_position = y_positions[i];
        double remaining_distance = remaining_distances[i];
        double velocity = velocities[i];
		double phi = phi_values[i];
        double velocity_fraction = velocity_fractions[i];
        double velocity_change_mode = velocity_change_modes[i];
        double parameter_setting = parameter_settings[i];
        double switch_params_flag = switch_params_flags[i];
	
        double use_v_psi = (parameter_setting == 1) ? v_psi_1 : v_psi_2;
        double use_lambda_s = (parameter_setting == 1) ? lambda_s_1 : lambda_s_2;
        double use_lambda_t = (parameter_setting == 1) ? lambda_t_1 : lambda_t_2;
        double use_beta = (parameter_setting == 1) ? beta_1 : beta_2;
        double use_t1 = (parameter_setting == 1) ? t1_1 : t1_2;
        double use_t2 = (parameter_setting == 1) ? t2_1 : t2_2;
		double use_sigma = (parameter_setting == 1) ? sigma_1 : sigma_2;
        double use_normalize = (parameter_setting == 1) ? normalize_factor_1 : normalize_factor_2;
		
		int requires_position_correction = 1;
		double time_elapsed = 0.0;
		
        double time_step = 0.0;
        double step_size = 0.0;
		double step_ang = 0.0;
		
		while (time_elapsed < delta_t) {
			if (remaining_distance == 0) { // no distance left
			
				// Compute time step (DeltaT)
				if (time_mode == 0) {
					time_step = delta_t;
				} else if (time_mode == 1) {
					time_step = erand(random_seed, use_lambda_t);
				} else if (time_mode == 2) {
					time_step = tpowdev(random_seed, use_beta, use_t1, use_t2, use_normalize);
				} else if (time_mode == 3) {
					time_step = delta_t + delta_t * gasdev(random_seed);
				}	

				// Compute step size (DeltaS)
				if (space_mode == 0) {
					step_size = epsilon;
				} else if (space_mode == 1) {
					step_size = erand(random_seed, use_lambda_s);
				} else if (space_mode == 2) {
					step_size = epsilon + epsilon * gasdev(random_seed);
				}
				
				// Compute ang step
				if (angle_mode == 0) {
					step_ang = use_sigma * (0.5-ran1(random_seed));
				} else{					
                    step_ang = rand_normal(0 , use_sigma, random_seed);
				}
				
				velocity = step_size / time_step;
				
				if ((time_elapsed + time_step) < delta_t) { // time step is shorter than dt
					time_elapsed += time_step;
					x_position += step_size * cos(step_ang);
					y_position += step_size * sin(step_ang);
				} else { // time step is too long, therefore only remaining time to dt is used
					x_position += ((delta_t - time_elapsed) * velocity) * cos(step_ang);
					y_position += ((delta_t - time_elapsed) * velocity) * sin(step_ang);
					phi = step_ang;
					remaining_distance = step_size - ((delta_t - time_elapsed) * velocity);
					velocity_fraction = velocity / use_v_psi;
					requires_position_correction = 0;
					break;
				}
			} 
			else // remaining distance exists
			{
                if ((global_velocity_change || switch_params_flag) && velocity_change_mode == 3) { // if particle behavior is choose new v, reset the existing distance and rechoose
                    remaining_distance = 0;
                    continue;
                }
				
				if (velocity_change_mode == 0) { 			// keep v
					step_size = remaining_distance;
					time_step = step_size / velocity;
				} else if (velocity_change_mode == 1) {		// retain distance
					velocity = velocity_fraction * use_v_psi;
					step_size = remaining_distance;
					time_step = step_size / velocity;
				} else if (velocity_change_mode == 2) {		// retain time
					time_step = remaining_distance / velocity;
					velocity = velocity_fraction * use_v_psi;
					step_size = velocity * time_step;
					velocity_fraction = velocity / use_v_psi;
				}
				
				step_ang = phi;
				
                if (time_step < delta_t) {
                    time_elapsed += time_step;
                    x_position += step_size * cos(step_ang);
					y_position += step_size * sin(step_ang);
                    remaining_distance = 0;
                } else {
                    x_position += (delta_t * velocity) * cos(step_ang);
					y_position += (delta_t * velocity) * sin(step_ang);
                    remaining_distance -= delta_t * velocity;
					requires_position_correction = 0;
                    break;
                }
			}
		}
		
        if(requires_position_correction == 1) //Corrects the t>dT bug when t needs to be dT
        {   
            x_position -= ((time_elapsed-delta_t)*velocity) * cos(step_ang);
			y_position -= ((time_elapsed-delta_t)*velocity) * sin(step_ang);
			phi = step_ang;
            remaining_distance = ((time_elapsed-delta_t)*velocity);
        }
		
        x_positions[i] = x_position;
		y_positions[i] = y_position;
        remaining_distances[i] = remaining_distance;
        velocities[i] = velocity;
		phi_values[i] = phi;
        velocity_fractions[i] = velocity_fraction;	
	}
    
}

#endif
