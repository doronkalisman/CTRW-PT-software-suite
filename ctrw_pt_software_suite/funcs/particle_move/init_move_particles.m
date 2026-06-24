function [sim,particle_sim] = init_move_particles(defs,sim,particle_sim,iter)

%% handle param sets. If only one kind of particles, simply populate the vars, for two sets, populate new particles and divide ratio + handle particle switching
if defs.param_sets == 1
    particle_sim.params_set(:) = 1;
    particle_sim.switch_param_set(:) = 0;
    particle_sim.change_v_mode(:) = defs.change_v_mode;
else
    for ind=1:length(particle_sim.params_set)
       if particle_sim.params_set(ind) == 0
           particle_sim.switch_param_set(ind) = 0;
           particle_sim.change_v_mode(ind) = defs.change_v_mode;
           if defs.param_sets == 1
               particle_sim.params_set(ind) = 1;
           else
               if rand() > defs.slow_to_fast_ratio                              
                   particle_sim.params_set(ind) = 1;
               else
                   particle_sim.params_set(ind) = 2;
               end
           end
       elseif particle_sim.params_set(ind) == 2
           if rand() > ((100-defs.slow_to_fast_likelihood)/100)
                particle_sim.params_set(ind) = 1;
                particle_sim.switch_param_set(ind) = 1;            
           end
       end   
    end    
end

%% hanlde global time dependent changes
if iter.v_change == 1
    if defs.change_v_mode ~= 0
        [low_v,low_v_ind] = mink(particle_sim.v,round(length(particle_sim.v)*defs.keep_v_ratio)); % percent of low v particles that will not have their velocities readjusted, so 1=just continue. 0=dist keep
        particle_sim.change_v_mode(low_v_ind) = 0;        
    end
end

%% call mex to move particles
[particle_sim.coords,particle_sim.DR,particle_sim.v,particle_sim.angle,particle_sim.vfraction,particle_sim.change_v_mode,particle_sim.params_set,particle_sim.switch_param_set,sim.CTRW_calc] = ...
    move_particles(defs.space_pdf,defs.time_pdf,defs.angle_pdf,defs.system_length,iter.v_psi,iter.d_psi,iter.beta,iter.sigma,...
    iter.delta_t,defs.t_final,defs.saving_interval,defs.btc_location,iter.gamma_par_1,iter.gamma_par_2,iter.tau,...
    particle_sim.coords,particle_sim.DR,particle_sim.v,particle_sim.angle,iter.v_change,particle_sim.vfraction,particle_sim.change_v_mode,...
    particle_sim.params_set,particle_sim.switch_param_set,...
    iter.v_psi_2,iter.d_psi_2,iter.beta_2,iter.sigma_2,iter.gamma_par_1_2,iter.gamma_par_2_2,iter.tau_2);

if defs.sim_dim == 1
    particle_sim.coords = particle_sim.coords';
end

particle_sim.v                      = particle_sim.v';
particle_sim.angle                  = particle_sim.angle';
particle_sim.DR                     = particle_sim.DR';
particle_sim.vfraction              = particle_sim.vfraction';
particle_sim.change_v_mode          = particle_sim.change_v_mode';
particle_sim.params_set             = particle_sim.params_set';
particle_sim.switch_param_set       = particle_sim.switch_param_set';
particle_sim.switch_param_set(:)    = 0;

end
