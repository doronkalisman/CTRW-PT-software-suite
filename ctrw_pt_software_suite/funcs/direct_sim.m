function [sim,outputs] = direct_sim(opti_flag,defs,sim,inputs,outputs)

    %% initializations

        % matrix builder
	sim.CTRW_matrix = CTRW_mat_builder(defs,inputs,1);
    sim.CTRW_matrix_2 = CTRW_mat_builder(defs,inputs,2);
	sim.max_dt = max(sim.CTRW_matrix(5,:));
	outputs.time_vector = sim.CTRW_matrix(2,:);
    
        % Prepering particle vectors
	sim.A_particle.coords = sim.A_particle.initial_coords';
	sim.A_particle.v = zeros(1,size(sim.A_particle.coords,2));
	sim.A_particle.DR = zeros(1,size(sim.A_particle.coords,2));
	sim.A_particle.angle = zeros(1,size(sim.A_particle.coords,2));
    sim.A_particle.vfraction = zeros(1,size(sim.A_particle.coords,2));
    sim.A_particle.params_set = zeros(1,size(sim.A_particle.coords,2));
    sim.A_particle.switch_param_set = zeros(1,size(sim.A_particle.coords,2));
    sim.A_particle.change_v_mode = zeros(1,size(sim.A_particle.coords,2));

	sim.B_particle.coords = sim.B_particle.initial_coords';
	sim.B_particle.v = zeros(1,size(sim.B_particle.coords,2));
	sim.B_particle.DR = zeros(1,size(sim.B_particle.coords,2));
	sim.B_particle.angle = zeros(1,size(sim.B_particle.coords,2));
    sim.B_particle.vfraction = zeros(1,size(sim.B_particle.coords,2));
    sim.B_particle.params_set = zeros(1,size(sim.B_particle.coords,2));
    sim.B_particle.switch_param_set = zeros(1,size(sim.B_particle.coords,2));
    sim.B_particle.change_v_mode = zeros(1,size(sim.B_particle.coords,2));    

	sim.C_particle.coords = sim.C_particle.initial_coords';
	sim.C_particle.v = zeros(1,size(sim.C_particle.coords,2));
	sim.C_particle.DR = zeros(1,size(sim.C_particle.coords,2));
	sim.C_particle.angle = zeros(1,size(sim.C_particle.coords,2));
    sim.C_particle.vfraction = zeros(1,size(sim.C_particle.coords,2));
    sim.C_particle.params_set = zeros(1,size(sim.C_particle.coords,2));
    sim.C_particle.switch_param_set = zeros(1,size(sim.C_particle.coords,2));
    sim.C_particle.change_v_mode = zeros(1,size(sim.C_particle.coords,2));    

        % initilazing vars
	sim.sim_time = 0;
	outputs.output_count = 1;
	outputs.output_times = [];
	sim.main_iterator = 1;

	sim.CTRW_t1   = [];
	sim.CTRW_t2   = [];
	sim.CTRW_l_s  = [];
	sim.CTRW_l_t  = [];
	sim.CTRW_norm = [];

    i = sim.main_iterator;
    
    %% Saving......
    if opti_flag == 0
        fprintf('saving data (simulation time: %f)\n',sim.sim_time);
        outputs.output_times = [outputs.output_times, sim.sim_time];
        outputs =  save_results(defs,sim,outputs);
    end

    %% main loop
    while (sim.sim_time <= defs.t_final)
        
		fclose all;

		iter.v_psi       = sim.CTRW_matrix(3,i);
		iter.d_psi       = sim.CTRW_matrix(4,i);    
		iter.delta_t     = sim.CTRW_matrix(5,i);
		iter.tau         = sim.CTRW_matrix(6,i);
		iter.beta        = sim.CTRW_matrix(7,i);
		iter.sigma       = sim.CTRW_matrix(8,i);
		iter.gamma_par_1 = sim.CTRW_matrix(9,i);
		iter.gamma_par_2 = sim.CTRW_matrix(10,i);

        
		iter.v_psi_2       = sim.CTRW_matrix_2(3,i);
		iter.d_psi_2       = sim.CTRW_matrix_2(4,i);    
		iter.tau_2         = sim.CTRW_matrix_2(6,i);
		iter.beta_2        = sim.CTRW_matrix_2(7,i);
		iter.sigma_2       = sim.CTRW_matrix_2(8,i);        
		iter.gamma_par_1_2 = sim.CTRW_matrix_2(9,i);
		iter.gamma_par_2_2 = sim.CTRW_matrix_2(10,i);
        
        iter.v_change = sim.CTRW_matrix(13,i);

		iter.dt_ratio = iter.delta_t/defs.delta_t;

		iter.a_particle.per_iteration = defs.a_particle.per_iteration*iter.dt_ratio;
		iter.b_particle.per_iteration = defs.b_particle.per_iteration*iter.dt_ratio;
		iter.c_particle.per_iteration = defs.c_particle.per_iteration*iter.dt_ratio;

        if strcmp(defs.b_particle.boundary_method,'rain_func')
            iter.b_particle.per_iteration = round(inputs.norm_recharge(i)*defs.delta_t * defs.b_particle.boundary_num * iter.dt_ratio);
        end


		%% BreakThroughCurve
        [outputs,sim] = btc_counter(defs,sim,outputs);

		%% Moving Particles........
        something_moved = 0;
        if (isempty(sim.A_particle.coords) == 0 && (defs.a_particle.mobility == 0))
            [sim,sim.A_particle] = init_move_particles(defs,sim,sim.A_particle,iter);
            something_moved = 1;
        end
        if (isempty(sim.B_particle.coords) == 0 && (defs.b_particle.mobility == 0))
            [sim,sim.B_particle] = init_move_particles(defs,sim,sim.B_particle,iter);
            something_moved = 1;
        end
        if (isempty(sim.C_particle.coords) == 0 && (defs.c_particle.mobility == 0))
            [sim,sim.C_particle] = init_move_particles(defs,sim,sim.C_particle,iter);
            something_moved = 1;
        end
        
        if something_moved == 1
            sim.CTRW_t1   = unique([sim.CTRW_t1,sim.CTRW_calc(1)]);
            sim.CTRW_t2   = unique([sim.CTRW_t2,sim.CTRW_calc(2)]);
            sim.CTRW_l_s  = unique([sim.CTRW_l_s,sim.CTRW_calc(3)]);
            sim.CTRW_l_t  = unique([sim.CTRW_l_t,sim.CTRW_calc(4)]);
            sim.CTRW_norm = unique([sim.CTRW_norm,sim.CTRW_calc(5)]);
        end


		sim.C_particle.before_reaction = length(sim.C_particle.coords);
		%% Particles Reaction.................
        if ( (isempty(sim.A_particle.coords) == 0) && (isempty(sim.B_particle.coords) == 0) && (defs.sim_type == 2) )
            sim = particleReaction(sim, defs);
        end		
		sim.C_particle.new_produced = length(sim.C_particle.coords) - sim.C_particle.before_reaction;
		sim.C_particle.total_produced = sim.C_particle.total_produced + sim.C_particle.new_produced;
		sim.A_particle.total_reacted = sim.C_particle.total_produced;
		sim.B_particle.total_reacted = sim.C_particle.total_produced;
        
        extent_of_reaction_dt = [sim.sim_time;sim.C_particle.total_produced];
        outputs.extent_of_reaction = [outputs.extent_of_reaction,extent_of_reaction_dt];


		%% Injecting new particles
        if ( (sim.sim_time >= defs.a_particle.boundary_time(1)) && (sim.sim_time < defs.a_particle.boundary_time(2)) && (iter.a_particle.per_iteration > 0) )
            sim.A_particle = injectNewParticles(defs,sim,inputs,iter,defs.a_particle,sim.A_particle,iter.a_particle);
			sim.A_particle.total_injected_num = sim.A_particle.total_injected_num + iter.a_particle.per_iteration;
        end        

        if ( (sim.sim_time >= defs.b_particle.boundary_time(1)) && (sim.sim_time < defs.b_particle.boundary_time(2)) && (iter.b_particle.per_iteration > 0) )
            sim.B_particle = injectNewParticles(defs,sim,inputs,iter,defs.b_particle,sim.B_particle,iter.b_particle);
			sim.B_particle.total_injected_num = sim.B_particle.total_injected_num + iter.b_particle.per_iteration;
        end
        
        if ( (sim.sim_time >= defs.c_particle.boundary_time(1)) && (sim.sim_time < defs.c_particle.boundary_time(2)) && (iter.c_particle.per_iteration > 0) )
            sim.C_particle = injectNewParticles(defs,sim,iter,inputs,defs.c_particle,sim.C_particle,iter.c_particle);
			sim.C_particle.total_injected_num = sim.C_particle.total_injected_num + iter.c_particle.per_iteration;
        end
        
        if opti_flag == 0
            fprintf('Simulation time: %f seconds....\n',(sim.sim_time));
        end


		%% Saving......
        if opti_flag == 0 && ( outputs.output_count <= defs.number_of_outputs && sim.sim_time > defs.times_of_interest(outputs.output_count) )
			fprintf('saving data (simulation time: %f)\n',sim.sim_time);
			outputs.output_times = [outputs.output_times, sim.sim_time];
			outputs =  save_results(defs,sim,outputs);
        end
                
		sim.sim_time = sim.sim_time + iter.delta_t;
		i = i + 1;

    end
    
        %% Saving......
    if opti_flag == 0        
        fprintf('saving data (simulation time: %f)\n',sim.sim_time);
        outputs.output_times = [outputs.output_times, sim.sim_time];
        outputs =  save_results(defs,sim,outputs);
    end
    
    sim.main_iterator = i;	
	
end