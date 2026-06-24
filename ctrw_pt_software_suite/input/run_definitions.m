function [defs,inputs] = run_definitions(iii)

    inputs.iii=iii;

    defs.run_date = datestr(now,'yyyy_mm_dd_HHMM');	
	defs.last_output_dir = strcat('C:\ctrw_output\',defs.run_date,'\');
    
    %% plotting definitions
    defs.plot_btc = 1;
    defs.plot_totals = 1;
    defs.plot_maps = 1;

    %% General parameters
    defs.sim_dim    = 2;                                                             % [1] - 1D, [2] - 2D
    defs.sim_type   = 2;                                                             % [1] - conservative, [2] - reactive
    defs.sim_method = 1;                                                             % [1] - direct, [2] - optimization
    
    defs.param_sets = 1;                                                             % [1] - one set of particles, [2] - two sets of particles (slow and fast, to be used for karst rain simulations)

    defs.btc_comparison = 0;                                                         % used for RMSE calculation. [0] - none, [1] - btc, [2] - cu_btc, [3] - rain

    %% Distribution functions selection
    defs.space_pdf      = 1;                                                         % [0] constant [1] decay exponent [2] TPL [3] normal
    defs.time_pdf       = 2;                                                         % [0] constant [1] decay exponent [2] TPL
    defs.angle_pdf      = 1;                                                         % [0] uniform  [1] normal 

    %% Output data style (from c++ code, recommended [1])
    defs.output_data_type  = 1;                                                      % [0] concentration map [1] x-y coordination
    defs.output_btc_type   = 0;                                                      % [0] regular [1] experiment [2] rain

    %% smooth btc definitions
    defs.smooth_btc         = 1;                                                     % [0] no smooth [1] smooth
    defs.sgol_order         = 2;
    defs.sgol_fl            = 11;

    %% CTRW params

    % main particle defs (fast set if applicable)
    v_psi_vec_run =    [5.7883e-3 5.9e-3 5.9e-3 5.9e-3 5.80e-3 5.80e-3 5.3e-3 5.2e-3 5.1e-3 7.06e-3 7.06e-3 7.06e-3 7.06e-3 7.06e-3 7.06e-3 7.06e-3 7.06e-3] * 60;
    d_psi_vec_run =    [1.3027e-4 0.70e-4 0.70e-4 0.70e-4 0.80e-4 0.80e-4 5.3e-4 5.2e-4 5.1e-4 7.06e-4 7.06e-4 7.06e-4 7.06e-4 7.06e-4 7.06e-4 7.06e-4 7.06e-4 7.06e-4] * 60;    
    tau_vec_run   =    [6     6     6] * -1;
    beta_vec_run  =    [1.9404   1.7   1.7];
    sigma_vec_run =    [pi/11.362 pi/4 pi/4];

    % slow
    v_psi_vec_run_2 =  [5e-5  5e-1  5e-1]* 60;
    d_psi_vec_run_2 =  [1e9   1e9   1e9]* 60;
    tau_vec_run_2   =  [8     9     10] * -1;
    beta_vec_run_2  =  [1.2   1.2   1.2];
    sigma_vec_run_2 =  [pi/4 pi/4 pi/4];

    defs.slow_to_fast_ratio = 0.95; % ratio for new particles introduced to the system. 0.3 -> 30% slow; 0.7 -> 70% slow
    defs.slow_to_fast_likelihood = 0.01; % likelihood of transition from slow to fast in each iteration for each particle
    
    defs.change_v_mode = 1; % [0] keep velocity [1] retain distance [2] retain time [3] rechoose v
    defs.keep_v_ratio = 0;  % ratio of particles that will always keep velocity
    
    %% Experiment (simulation) set-up parameters
    defs.system_height   = 5;                                                     % [mm]
    defs.system_width    = 50;                                                    % [mm]
    defs.system_length   = 500;                                                  % [mm]
    
    defs.system_binNumber = 500;
    defs.system_binSize  = round(defs.system_length/defs.system_binNumber);

    defs.porosity = 0.38;

    defs.full_system_width    = 50;                                               % [mm]
    defs.full_system_length   = 500;                                             % [mm]
    defs.system_area = defs.system_height*defs.full_system_width;
    defs.system_volume = defs.system_height*defs.full_system_width*defs.full_system_length*defs.porosity;
    
    defs.btc_location = 500;   % a point (x coordinate) relative to the injection point in which the BTC will be measured [mm]    

    %% Simulation time variables
    delta_t               = [300 10 10];                                              % Simulation Time inteval [s]
    t_final               = [21000 29100 29100];                                     % Simulation Final Time [s]
    defs.saving_interval  = 180;                                                     % Save particles data each "savingInterval" [s]
   
    %% karst definitions
    if defs.param_sets == 2 
        inputs.catchment_image      = 'input/karst/catch.jpg';
        inputs.catchment_image_data = karst_image_processing(inputs.catchment_image); 
    
        inputs.Lfactor=[1.6, 1.6, 1.6];
        
        defs.system_length          =  inputs.catchment_image_data.max_distance*inputs.Lfactor(iii);  % [mm]
        defs.original_system_length =  inputs.catchment_image_data.max_distance;

        defs.karst_samp_time = 900;

        defs.karst_time_per = "2016";
    end    

    %% CTRW parameters
    defs.v_psi = v_psi_vec_run(iii);                                                   % particles average velocity [cm/min = cm/sec * (60)]
    defs.d_psi = d_psi_vec_run(iii);                                                   % generalized dispersion
    defs.tau   = tau_vec_run(iii);                                                     % t1/t2 - exponent
    defs.beta  = beta_vec_run(iii);                                                    % length scale
    defs.sigma = sigma_vec_run(iii);                                                   % Transverse dispersion

    if defs.param_sets == 2
        defs.v_psi_2 = v_psi_vec_run_2(iii);                                                   % particles average velocity [cm/min = cm/sec * (60)]
        defs.d_psi_2 = d_psi_vec_run_2(iii);                                                   % generalized dispersion
        defs.tau_2   = tau_vec_run_2(iii);                                                     % t1/t2 - exponent
        defs.beta_2  = beta_vec_run_2(iii);                                                    % length scale
        defs.sigma_2 = sigma_vec_run_2(iii);     
    else
        defs.v_psi_2 = defs.v_psi;                                                   % particles average velocity [cm/min = cm/sec * (60)]
        defs.d_psi_2 = defs.d_psi;                                                   % generalized dispersion
        defs.tau_2   = defs.tau;                                                     % t1/t2 - exponent
        defs.beta_2  = defs.beta;                                                    % length scale
        defs.sigma_2 = defs.sigma;        
    end

    defs.delta_t = delta_t(iii);
    defs.t_final = t_final(iii);

    defs.mean_cross_time = ((defs.system_length/10) / (defs.v_psi/60)) * 2;                   % mean cross time in seconds * factor 

    %% Optimizer parameters
%   Parameter:                  v_psi     ,     beta,    D_psi,         tau,    sigma
    defs.optimizer_LB       = [ 5.66e-3*60,     1.65,    1.0e-4*60,     -8,     defs.sigma  ];  % lower boundary
    defs.optimizer_UB       = [ 6.00e-3*60,     1.85,    1.8e-4*60,     -6,     defs.sigma  ];  % upper boundary    
    
    defs.optimizer_TolFun   = 1e-6;     % Optimizer tolerance in y.
    defs.optimizer_TolX     = 1e-5;     % Optimizer tolerance in x.
    defs.optimizer_MaxIter  = 50;       % Optimizer number of iterations.    
    
    
    %% Number of particles
    defs.a_particle.initial_num  = 1e5;
    defs.a_particle.boundary_num = 0e4;
    defs.a_particle.total_num = defs.a_particle.initial_num+defs.a_particle.boundary_num;

    defs.b_particle.initial_num  = 0e4;
    defs.b_particle.boundary_num = 1e4;
    defs.b_particle.total_num = defs.b_particle.initial_num+defs.b_particle.boundary_num;

    defs.c_particle.initial_num  = 0e2;
    defs.c_particle.boundary_num = 0e4;
    defs.c_particle.total_num = defs.c_particle.initial_num+defs.c_particle.boundary_num;
    
    defs.remove_particles_under_threshold = 0;


    %% Initial and Boundary conditions

    % A particles
    defs.a_particle.initial_inlet    = [0,0; defs.system_length,defs.system_width];
    defs.a_particle.initial_conc     = 1;
    defs.a_particle.initial_method   = 'uniformSpreading';

    defs.a_particle.boundary_inlet   = [50,50; 50,50];
    defs.a_particle.boundary_conc    = 1;
    defs.a_particle.boundary_time    = [defs.t_final/2,defs.t_final];
    defs.a_particle.boundary_method  = 'pulse';

    % B particles
    defs.b_particle.initial_inlet    = [0,defs.system_width/4; 10,defs.system_width*3/4];
    defs.b_particle.initial_conc     = 1;
    defs.b_particle.initial_method  = 'uniformSpreading';

    defs.b_particle.boundary_inlet   = [0,defs.system_width/2; defs.system_length,defs.system_width/2];
    defs.b_particle.boundary_conc    = 1;
    defs.b_particle.boundary_time    = [0,defs.delta_t];
    defs.b_particle.boundary_time    = [0,10*60];    
    defs.b_particle.boundary_method  = 'pulse';

    % C particles
    defs.c_particle.initial_inlet    = [0,0; 0,0];
    defs.c_particle.initial_conc     = 0;
    defs.c_particle.initial_method   = 'pulse';

    defs.c_particle.boundary_inlet   = [0,0; 0,0];
    defs.c_particle.boundary_conc    = 0;
    defs.c_particle.boundary_time    = [0,0];
    defs.c_particle.boundary_method  = 'pulse';
	
	
    %% For Time-Dependent simulations
    defs.step_td_vector   = 1;
    defs.step_td_vector_2 = 0;
    defs.td_style         = 0;                                % [0] - constant. [1] - fluctioations. [2] - steps. [3] - increasing. [4] - decreasing. [5] - rain.
    defs.keep_dv_ratio    = 1;
    
    defs.alpha                  = 10;                         % alpha = high_velocity/low_velocity
    defs.fluctuation_start_time = 0%defs.t_final/2;                  % fluctuation starting time [s]
    defs.fluctuation_end_time   = defs.t_final%defs.t_final/2+defs.t_final/4;        % fluctuation ending time [s]

    if iii == 1
        defs.step_td_vector   = [
                                0 defs.t_final/6 defs.v_psi*0.5;
                                defs.t_final/6 defs.t_final*2/6 defs.v_psi*2
                                defs.t_final*2/6 defs.t_final defs.v_psi
                                % 0 20*60 defs.v_psi*0.8065;
                                % 20*60 defs.t_final defs.v_psi
                         ];
        defs.step_td_vector_2 = [
                                0 20*60 defs.v_psi_2*0.8065;
                                20*60 defs.t_final defs.v_psi_2
                         ];        
    elseif iii == 2
        defs.step_td_vector   = [
                                0 20*60 defs.v_psi*0.8065;
                                20*60 25*60 defs.v_psi
                                25*60 45*60 defs.v_psi*7
                                45*60 195*60 defs.v_psi*0.2
                                195*60 defs.t_final defs.v_psi
                        ];
        defs.step_td_vector_2 = [
                                0 20*60 defs.v_psi_2*0.8065;
                                20*60 25*60 defs.v_psi_2
                                25*60 45*60 defs.v_psi_2*7
                                45*60 195*60 defs.v_psi_2*0.2
                                195*60 defs.t_final defs.v_psi_2
                        ];
    end

    defs.increase_factor = 1e-2;%1e-4
    defs.max_v = defs.v_psi*100;
    defs.max_v_2 = defs.v_psi_2*100;
 % defs.max_v = defs.v_psi*10;
 %    defs.max_v_2 = defs.v_psi_2*10;


    defs.decrease_factor = 1e-2;%1e-4
    defs.min_v = defs.v_psi/100;
    defs.min_v_2 = defs.v_psi_2/100;

    %% Outputs....
    defs.number_of_outputs = 8; 
    defs.times_of_interest = round(linspace(0,min(defs.mean_cross_time,defs.t_final),defs.number_of_outputs)); % Times in which results will be displayed

    defs.resamp_factor = 1;

    %% Reaction parameters
    defs.a_particle.mobility = 1;                                        % [0] mobile [1] immobile
    defs.b_particle.mobility = 0;                                        % [0] mobile [1] immobile
    defs.c_particle.mobility = 0;                                        % [0] mobile [1] immobile
    defs.reaction_radius     = 2.5e-2;                                     % a radius which reaction (might) occur [mm]	

    %% Plot colors
    defs.colors = lines(4);                               % Option 1, automatic colors.
%   defs.colors = [0 0.7 0; .9 0 0; .5 .15 .5; 0 0 1];    % Option 2, manual colors.    
		
	
end