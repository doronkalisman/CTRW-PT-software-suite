function outputs = save_results(defs,sim,outputs)

            filename = strcat(defs.A_coords_data_dir,'sim_time_',num2str(sim.sim_time),'.mat');
            to_save = sim.A_particle.coords;
            save(filename,'to_save');
            
            filename = strcat(defs.B_coords_data_dir,'sim_time_',num2str(sim.sim_time),'.mat');
            to_save = [sim.B_particle.coords; sim.B_particle.params_set];
            save(filename,'to_save');
            
            filename = strcat(defs.C_coords_data_dir,'sim_time_',num2str(sim.sim_time),'.mat');
            to_save = sim.C_particle.coords;
            save(filename,'to_save');
            
            outputs.output_count = outputs.output_count + 1;
            
end