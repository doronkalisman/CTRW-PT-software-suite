function [particle_coords,particle_v,particle_angle,particle_DR] = remove_threshold_particles(system_length,system_width,...
    particle_coords,particle_v,particle_angle,particle_DR,max_particle_in_mm_cell)

    [particle_hist,Xedges,Yedges,binX,binY] = histcounts2(particle_coords(1,:),particle_coords(2,:),[system_length system_width],'XBinLimits',[0 system_length],'YBinLimits',[0 system_width]);
    particle_threshold = max_particle_in_mm_cell*(20/150);
        
    [rem_x,rem_y] = find(particle_hist > 0 & particle_hist < particle_threshold);
    parts_to_remove = [];
    
    for k=1:length(rem_x)
        x_pars = find(binX==rem_x(k));
        y_pars = find(binY==rem_y(k));
                
        parts_to_remove = [parts_to_remove intersect(x_pars,y_pars)];
    end
    
    particle_coords(:,parts_to_remove) = [];
    
    particle_v(parts_to_remove) = [];
    particle_angle(parts_to_remove) = [];
    particle_DR(parts_to_remove) = [];
end

