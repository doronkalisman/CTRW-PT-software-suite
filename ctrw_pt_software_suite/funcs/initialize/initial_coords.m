function sim_particle = initial_coords(defs,particle_defs,inputs,sim_particle)

    sim_particle.particle_mass = 0;
    sim_particle.max_particle_in_mm_cell = 0;

    if (strcmp(particle_defs.initial_method,'shape') == 1)
        exp_total_mass = inputs.max_mass; % mg
        c0 = 0.1500; % ppm/1000 = mg/ml
        c0_mm = c0 / 1000; % mg/mm^3
        
        max_mm_mass = 1*1*defs.system_height*defs.porosity*c0_mm; % mg
        sim_particle.particle_mass = exp_total_mass/particle_defs.initial_num; % mg
        
        initial_mass_matrix = inputs.initial_conc_matrix*max_mm_mass; % mg
        
        exp_total_mass_tx = sum(sum(initial_mass_matrix));
        weight_factor = exp_total_mass / exp_total_mass_tx;
%         initial_conc_matrix_corr = initial_conc_matrix * (weight_factor);
        
%         initial_mass_matrix = initial_conc_matrix_corr*max_mm_mass;
        initial_mass_matrix = initial_mass_matrix * weight_factor;
%         particle_mass = particle_mass * weight_factor;

        initial_particle_matrix = round(initial_mass_matrix/sim_particle.particle_mass);
        sim_particle.max_particle_in_mm_cell = max(max(initial_particle_matrix));

        p_counter = 1;
        for x=1:defs.system_length-1
            for y=1:defs.system_width-1
                N = initial_particle_matrix(y,x);
                x_initial_coords(p_counter:p_counter+N-1) = x -1 + rand(1,N)*2;
                y_initial_coords(p_counter:p_counter+N-1) = y -1 + rand(1,N)*2;
                p_counter = p_counter+N;
            end
        end        
        sim_particle.initial_coords = [x_initial_coords',y_initial_coords'];
    else
        x_start = particle_defs.initial_inlet(1,1);
        y_start = particle_defs.initial_inlet(1,2);
        
        if (strcmp(particle_defs.initial_method,'rain_func') == 1)
            x_end   = particle_defs.boundary_inlet(2,1);
            y_end   = particle_defs.boundary_inlet(2,2);
        
            x = (random(inputs.catchment_image_data.kernel_pdf_data,particle_defs.initial_num,1)) ;
            x = defs.original_system_length-x; % turn the distances into coordinates, aד distances are the distance from the spring located at END of 1D pipe
            x = x/inputs.Lfactor(inputs.iii) ; 
            y = y_start + (random(inputs.catchment_image_data.kernel_pdf_data,particle_defs.initial_num,1));
        elseif (strcmp(particle_defs.initial_method,'pulse') == 1)
            x_end   = x_start + defs.system_binSize;
            y_end   = y_start + defs.system_binSize;
        
            x = ((x_end-x_start).*rand(particle_defs.initial_num,1,'double') + x_start);
            y = ((y_end-y_start).*rand(particle_defs.initial_num,1,'double') + y_start);
        elseif (strcmp(particle_defs.initial_method,'uniformSpreading') == 1)
            x_end   = particle_defs.initial_inlet(2,1);
            y_end   = particle_defs.initial_inlet(2,2);
            
            x = ((x_end-x_start).*rand(particle_defs.initial_num,1,'double') + x_start);
            y = ((y_end-y_start).*rand(particle_defs.initial_num,1,'double') + y_start);
        end
       
        if defs.sim_dim == 1
            sim_particle.initial_coords = x;        
        else
            sim_particle.initial_coords = [x,y];
        end
        
    end

end