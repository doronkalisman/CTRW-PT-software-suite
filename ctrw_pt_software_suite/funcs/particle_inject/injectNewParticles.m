function particle_sim = injectNewParticles(defs,sim,inputs,iter,particle_defs,particle_sim,particle_iter)
 
x_start = particle_defs.boundary_inlet(1,1);
y_start = particle_defs.boundary_inlet(1,2);

if (strcmp(particle_defs.boundary_method,'pulse') == 1)                
    x_end   = x_start + defs.system_binSize;
    y_end   = y_start + defs.system_binSize;
    x = ((x_end-x_start).*rand(particle_iter.per_iteration,1,'double') + x_start);
    y = ((y_end-y_start).*rand(particle_iter.per_iteration,1,'double') + y_start);
elseif (strcmp(particle_defs.boundary_method,'uniformSpreading') == 1) || (strcmp(particle_defs.boundary_method,'steps') == 1)
    x_end   = particle_defs.boundary_inlet(2,1);
    y_end   = particle_defs.boundary_inlet(2,2);
    x = ((x_end-x_start).*rand(particle_iter.per_iteration,1,'double') + x_start);
    y = ((y_end-y_start).*rand(particle_iter.per_iteration,1,'double') + y_start);
elseif (strcmp(particle_defs.boundary_method,'NormSpreading') == 1)
    x_end   = particle_defs.boundary_inlet(2,1);
    y_end   = particle_defs.boundary_inlet(2,2);
    x = x_start + (x_end-x_start)*sum(rand(particle_iter.per_iteration,6),2)/6;
    y = y_start + (y_end-y_start)*sum(rand(particle_iter.per_iteration,6),2)/6;
elseif (strcmp(particle_defs.boundary_method,'rain_func') == 1)
    x_end   = particle_defs.boundary_inlet(2,1);
    y_end   = particle_defs.boundary_inlet(2,2);
    x = (random(inputs.catchment_image_data.kernel_pdf_data,particle_iter.per_iteration,1)) ;
    x = defs.original_system_length-x; % turn the distances into coordinates, as distances are the distance from the spring located at END of 1D pipe
    x = x/inputs.Lfactor(inputs.iii) ;
    y = y_start + (random(inputs.catchment_image_data.kernel_pdf_data,particle_iter.per_iteration,1)) ;
end

     

if (defs.sim_dim == 1)
    new_particles = [x]; 
else
    new_particles = [x,y]; 
end

new_particles = new_particles';


if (isempty(particle_sim.coords) == 1)
    particle_sim.coords = new_particles;
    particle_sim.v = zeros(1,size(new_particles,2));
    particle_sim.angle = zeros(1,size(new_particles,2));
    particle_sim.DR = zeros(1,size(new_particles,2));
    particle_sim.vfraction = zeros(1,size(new_particles,2));
    particle_sim.params_set = zeros(1,size(new_particles,2));
    particle_sim.switch_param_set = zeros(1,size(new_particles,2));
    particle_sim.change_v_mode = zeros(1,size(new_particles,2));
else
    particle_sim.coords  = [particle_sim.coords,new_particles];
    particle_sim.v    = [particle_sim.v,zeros(1,size(new_particles,2))];
    particle_sim.angle    = [particle_sim.angle,zeros(1,size(new_particles,2))];
    particle_sim.DR     = [particle_sim.DR,zeros(1,size(new_particles,2))];
    particle_sim.vfraction     = [particle_sim.vfraction,zeros(1,size(new_particles,2))];
    particle_sim.params_set     = [particle_sim.params_set,zeros(1,size(new_particles,2))];
    particle_sim.switch_param_set = [particle_sim.switch_param_set,zeros(1,size(new_particles,2))];
    particle_sim.change_v_mode = [particle_sim.change_v_mode,zeros(1,size(new_particles,2))];

end



end
