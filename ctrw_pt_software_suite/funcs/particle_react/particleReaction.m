function sim = particleReaction(sim,defs)

    if (size(sim.A_particle.coords,2) > size(sim.A_particle.coords,1) && ((size(sim.A_particle.coords,1)>1)))
        sim.A_particle.coords           = sim.A_particle.coords';
        sim.A_particle.v                = sim.A_particle.v';
        sim.A_particle.DR               = sim.A_particle.DR';
        sim.A_particle.angle            = sim.A_particle.angle';
        sim.A_particle.vfraction        = sim.A_particle.vfraction';
        sim.A_particle.params_set       = sim.A_particle.params_set';
        sim.A_particle.switch_param_set = sim.A_particle.switch_param_set';
        sim.A_particle.change_v_mode    = sim.A_particle.change_v_mode';
    end
    
    if (size(sim.B_particle.coords,2) > size(sim.B_particle.coords,1) && ((size(sim.B_particle.coords,1)>1)))
        sim.B_particle.coords           = sim.B_particle.coords';
        sim.B_particle.v                = sim.B_particle.v';
        sim.B_particle.DR               = sim.B_particle.DR';
        sim.B_particle.angle            = sim.B_particle.angle';
        sim.B_particle.vfraction        = sim.B_particle.vfraction';
        sim.B_particle.params_set       = sim.B_particle.params_set';
        sim.B_particle.switch_param_set = sim.B_particle.switch_param_set';
        sim.B_particle.change_v_mode    = sim.B_particle.change_v_mode';
    end
    
    if ((size(sim.C_particle.coords,2) > size(sim.C_particle.coords,1)) && ((size(sim.C_particle.coords,1)>1)))
        sim.C_particle.coords           = sim.C_particle.coords';
        sim.C_particle.v                = sim.C_particle.v';
        sim.C_particle.DR               = sim.C_particle.DR';
        sim.C_particle.angle            = sim.C_particle.angle';
        sim.C_particle.vfraction        = sim.C_particle.vfraction';
        sim.C_particle.params_set       = sim.C_particle.params_set';
        sim.C_particle.switch_param_set = sim.C_particle.switch_param_set';
        sim.C_particle.change_v_mode    = sim.C_particle.change_v_mode';
    end
    
%     sim.C_particle.coords   = reshape(sim.C_particle.coords,size(sim.C_particle.coords,2),size(sim.C_particle.coords,1));
%     sim.C_particle.v     = reshape(sim.C_particle.v,length(sim.C_particle.v),1);
%     sim.C_particle.DR      = reshape(sim.C_particle.DR,length(sim.C_particle.DR),1);
%     sim.C_particle.angle     = reshape(sim.C_particle.angle,length(sim.C_particle.angle),1);


    while (true)
        
        if ((isempty(sim.A_particle.coords) == 1) || (isempty(sim.B_particle.coords) == 1))
            break;
        end
        max_A_corrdinates = max(sim.A_particle.coords(:,1));
        min_A_corrdinates = min(sim.A_particle.coords(:,1));
        
        IDX = uint32(1:size(sim.B_particle.coords,1));
        ind = IDX(((sim.B_particle.coords(:,1) > (min_A_corrdinates-defs.reaction_radius)) &...
            (sim.B_particle.coords(:,1) < (max_A_corrdinates+defs.reaction_radius))))'; % ind holds only the indices of B particles within the A limits
        
        input_B = sim.B_particle.coords(ind,:); % coords of relevant B particles (within A limits)
        
        if (isempty(input_B) == 1)
            break;
        end
         
        tree = kdtree_build(sim.A_particle.coords);
        [idxs(:,1),idxs(:,2)] = kdtree_nearest_neighbor(tree,input_B);
    %      [idxs(:,1),idxs(:,2)] = kdtree_nearest_neighbor(tree,sim.B_particle.coords);
        idxs(:,3) = 1:1:size(idxs,1);
        idxs(:,3) = ind(idxs(:,3));
        [C, ia, ic] = unique(idxs(:,1),'stable');
        goes = idxs(ia,:);
        goes = goes((goes(:,2) < defs.reaction_radius),:);
        
        
        if (isempty(goes) == 1)
            break;
        end
        
        
        if ((isempty(idxs) == 0))
            if(isempty(sim.C_particle.coords) == 1)
                nlen = 1;
                R_occ = goes;
                sim.C_particle.coords           = ((sim.A_particle.coords(R_occ(:,1),:) + sim.B_particle.coords(R_occ(:,3),:))./2);
                sim.C_particle.v                = zeros(size(sim.C_particle.coords,1),1);
                sim.C_particle.angle            = zeros(size(sim.C_particle.coords,1),1);
                sim.C_particle.DR               = zeros(size(sim.C_particle.coords,1),1);
                sim.C_particle.vfraction        = zeros(size(sim.C_particle.coords,1),1);
                sim.C_particle.params_set       = zeros(size(sim.C_particle.coords,1),1);
                sim.C_particle.switch_param_set = zeros(size(sim.C_particle.coords,1),1);
                sim.C_particle.change_v_mode    = zeros(size(sim.C_particle.coords,1),1);              
                
                
            else
                nlen = size(sim.C_particle.coords,1)+1;
                R_occ = goes; 
                sim.C_particle.coords(nlen:(nlen-1)+size(goes,1),:) = ((sim.A_particle.coords(R_occ(:,1),:) + sim.B_particle.coords(R_occ(:,3),:))./2);  
                    
                sim.C_particle.v(nlen:(nlen-1)+size(goes,1),1)                  = 0;
                sim.C_particle.angle(nlen:(nlen-1)+size(goes,1),1)              = 0;
                sim.C_particle.DR(nlen:(nlen-1)+size(goes,1),1)                 = 0;
                sim.C_particle.vfraction(nlen:(nlen-1)+size(goes,1),1)          = 0;
                sim.C_particle.params_set(nlen:(nlen-1)+size(goes,1),1)         = 0;
                sim.C_particle.switch_param_set(nlen:(nlen-1)+size(goes,1),1)   = 0;
                sim.C_particle.change_v_mode(nlen:(nlen-1)+size(goes,1),1)      = 0;
            end
            
            
            
            
            sim.A_particle.coords(R_occ(:,1),:)                 = [];
            sim.A_particle.v(R_occ(:,1),:)                      = [];
            sim.A_particle.angle(R_occ(:,1),:)                  = [];
            sim.A_particle.DR(R_occ(:,1),:)                     = [];
            sim.A_particle.vfraction(R_occ(:,1),:)              = [];
            sim.A_particle.params_set(R_occ(:,1),:)             = [];
            sim.A_particle.switch_param_set(R_occ(:,1),:)       = [];
            sim.A_particle.change_v_mode(R_occ(:,1),:)          = [];
            
            sim.B_particle.coords(R_occ(:,3),:)                 = [];
            sim.B_particle.v(R_occ(:,3),:)                      = [];
            sim.B_particle.angle(R_occ(:,3),:)                  = [];
            sim.B_particle.DR(R_occ(:,3),:)                     = [];
            sim.B_particle.vfraction(R_occ(:,3),:)              = [];
            sim.B_particle.params_set(R_occ(:,3),:)             = [];
            sim.B_particle.switch_param_set(R_occ(:,3),:)       = [];
            sim.B_particle.change_v_mode(R_occ(:,3),:)          = [];
            kdtree_delete(tree);
            clear idxs
            
            
        end
        
    end

    sim.A_particle.coords           = sim.A_particle.coords';
    sim.A_particle.v                = sim.A_particle.v';
    sim.A_particle.DR               = sim.A_particle.DR';
    sim.A_particle.angle            = sim.A_particle.angle';
    sim.A_particle.vfraction        = sim.A_particle.vfraction';
    sim.A_particle.params_set       = sim.A_particle.params_set';
    sim.A_particle.switch_param_set = sim.A_particle.switch_param_set';
    sim.A_particle.change_v_mode    = sim.A_particle.change_v_mode';
    
    sim.B_particle.coords           = sim.B_particle.coords';
    sim.B_particle.v                = sim.B_particle.v';
    sim.B_particle.DR               = sim.B_particle.DR';
    sim.B_particle.angle            = sim.B_particle.angle';
    sim.B_particle.vfraction        = sim.B_particle.vfraction';
    sim.B_particle.params_set       = sim.B_particle.params_set';
    sim.B_particle.switch_param_set = sim.B_particle.switch_param_set';
    sim.B_particle.change_v_mode    = sim.B_particle.change_v_mode';
    
    sim.C_particle.coords           = sim.C_particle.coords';
    sim.C_particle.v                = sim.C_particle.v';
    sim.C_particle.DR               = sim.C_particle.DR';
    sim.C_particle.angle            = sim.C_particle.angle';
    sim.C_particle.vfraction        = sim.C_particle.vfraction';
    sim.C_particle.params_set       = sim.C_particle.params_set';
    sim.C_particle.switch_param_set = sim.C_particle.switch_param_set';
    sim.C_particle.change_v_mode    = sim.C_particle.change_v_mode';

end