function CTRW_matrix = CTRW_mat_builder(defs,inputs,params_set)
   
    if params_set == 1
       use_tau = defs.tau;
       use_beta = defs.beta;
       use_v_psi = defs.v_psi;
       use_d_psi = defs.d_psi;
       use_step_td_vector = defs.step_td_vector;
       use_max_v = defs.max_v;
       use_min_v = defs.min_v;
    elseif params_set == 2
       use_tau = defs.tau_2;
       use_beta = defs.beta_2;
       use_v_psi = defs.v_psi_2;
       use_d_psi = defs.d_psi_2;
       use_step_td_vector = defs.step_td_vector_2;
       use_max_v = defs.max_v_2;
       use_min_v = defs.min_v_2;
    end

    gam_1 = real(igamma(-use_beta,10^use_tau));
    gam_2 = real(igamma(1-use_beta,10^use_tau));
    dv_ratio = use_d_psi/use_v_psi;

    if (defs.td_style == 1)
        FastVelocityTotalTime = (defs.fluctuation_end_time-defs.fluctuation_start_time)./2;
        SlowVelocityTotalTime = (defs.fluctuation_end_time-defs.fluctuation_start_time)./2;
        vSlow = (use_v_psi.*(FastVelocityTotalTime+SlowVelocityTotalTime))./(defs.alpha.*FastVelocityTotalTime+SlowVelocityTotalTime);
        vFast = defs.alpha.*vSlow;
    elseif (defs.td_style == 2)
        max_td_steps = size(use_step_td_vector,1);
        current_td_step = 1;
    end

    step_v_psi = use_v_psi;
    
    sim_time = 0;
    i = 1;
    while (sim_time <= defs.t_final)

        CTRW_matrix(1,i) = i;
        CTRW_matrix(2,i) = sim_time;
                
        if (defs.td_style == 0)
            step_v_psi = use_v_psi;
        elseif (defs.td_style == 1)
            if ( sim_time >= defs.fluctuation_start_time && sim_time <= defs.fluctuation_end_time )
                if (mod(i,2) ~= 0)
                    step_v_psi = vFast;
                else
                    step_v_psi = vSlow;
                end
            end
        elseif (defs.td_style == 2)
            if ( sim_time >= use_step_td_vector(current_td_step,2) && current_td_step ~= max_td_steps )
                current_td_step = current_td_step+1;
            end
            step_v_psi = use_step_td_vector(current_td_step,3);
        elseif (defs.td_style == 3)
            if (step_v_psi <= use_max_v)
                step_v_psi = step_v_psi + defs.increase_factor;
            end
        elseif (defs.td_style == 4)
            if (step_v_psi >= use_min_v)
                step_v_psi = step_v_psi - defs.decrease_factor;
            end
        elseif (defs.td_style == 5)
            step_v_psi = use_v_psi * inputs.norm_recharge(i);
        end
        
        if defs.keep_dv_ratio == 1
            step_d_psi = dv_ratio*step_v_psi;
        else
            step_d_psi = use_d_psi;
        end
        
        if (defs.sim_type == 2)
            step_delta_t = round(defs.delta_t/(step_v_psi/use_v_psi));
        else
            step_delta_t = defs.delta_t;
        end        
        step_delta_t = defs.delta_t;
        
        CTRW_matrix(3,i) = step_v_psi;
        CTRW_matrix(4,i) = step_d_psi;
        CTRW_matrix(5,i) = step_delta_t;
        CTRW_matrix(6,i) = use_tau;
        CTRW_matrix(7,i) = use_beta;
        CTRW_matrix(8,i) = defs.sigma;
        
        CTRW_matrix(9,i)  = gam_1;
        CTRW_matrix(10,i) = gam_2;
        
        CTRW_matrix(11,i) = ((step_v_psi/60)*step_delta_t*(defs.system_area/100))/(defs.system_volume/1000);
        
        sim_time = sim_time + step_delta_t;
        i = i+1;
    end
    
    CTRW_matrix(12,:) = cumsum(CTRW_matrix(11,:));    
    
    v_changes = [0, diff(CTRW_matrix(3,:))];
    v_changes(v_changes~=0) = 1;
    CTRW_matrix(13,:) = v_changes;

end