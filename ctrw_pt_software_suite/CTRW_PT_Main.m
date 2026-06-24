for iii=1:1     % use loop if multiple seperate runs are required


    %% CTRW-PT main initialization
    clc;
    clearvars -except iii;
    close all;          
    clear mex;
,
    pathsLoc = cd;
	addpath(genpath(strcat(pathsLoc,'\funcs\')));
    addpath(strcat(pathsLoc,'\input\'));
        
    [defs, inputs] = run_definitions(iii);  % import defs from file    
    [defs,sim,inputs,outputs] = initialize_params(defs, inputs, iii);
    initialize_mex(defs.sim_dim); % mex C++ files
    
    
    %% Assign initial coordinates for particles 
	sim.A_particle = initial_coords(defs,defs.a_particle,inputs,sim.A_particle);
    sim.B_particle = initial_coords(defs,defs.b_particle,inputs,sim.B_particle);
    sim.C_particle = initial_coords(defs,defs.c_particle,inputs,sim.C_particle);
    
    
    %% main logic - Running direct/optimisation sim
    if defs.sim_method == 1
        [sim,outputs] = direct_sim(0,defs,sim,inputs,outputs);
    elseif defs.sim_method == 2
        fit_par         =   [defs.v_psi     ,defs.beta  ,defs.d_psi     ,defs.tau   ,defs.sigma];    % fitting parameters
        LB              =   defs.optimizer_LB;    % lower boundary
        UB              =   defs.optimizer_UB;    % upper boundary
        OPTS            =   optimset('TolFun',defs.optimizer_TolFun,'TolX',defs.optimizer_TolX,'MaxIter',defs.optimizer_MaxIter,'display','iter');

        [fit_par, fval] =   fminsearchbnd('optimize_sim', fit_par, LB, UB, OPTS, defs, sim, inputs, outputs);
        
            % Running direct sim with found parameters
        defs.v_psi = fit_par(1);
        defs.beta = fit_par(2);
        defs.d_psi = fit_par(3);
        defs.tau = fit_par(4);
        defs.sigma = fit_par(5);
        [sim,outputs] = direct_sim(0,defs,sim,inputs,outputs);
    else
        error('defs.sim_method should be either 1 (Direct) or 2 (Optimizer)')
    end
    
    
    %% outputs
    
        % prepare for plotting
    [inputs,outputs] = prepare_for_output(defs,sim,inputs,outputs);
    
            % save BTC data
    save_btc_data(defs,outputs);

            % calculating RMSE
    outputs = calc_rmse(defs,inputs,outputs); 
    
        % plots
    if defs.plot_btc
        printBTC(defs,sim,inputs,outputs);
    end
    if defs.plot_maps
        plot_particles(defs,outputs);
    end
    
        % saving metadata
    save_metadata(defs,sim,inputs,outputs);

    
end
