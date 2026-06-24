function [inputs,outputs] = prepare_for_output(defs,sim,inputs,outputs)

    outputs.sim_a = sim.A_particle;
    outputs.sim_b = sim.B_particle;
    outputs.sim_c = sim.C_particle;
    
    outputs.sim_c = rmfield(outputs.sim_c, 'before_reaction');
    outputs.sim_c = rmfield(outputs.sim_c, 'new_produced');

    if (defs.a_particle.initial_num + defs.a_particle.boundary_num > 0)
        outputs.a_particle_plot = 1;
    end
    if (defs.b_particle.initial_num + defs.b_particle.boundary_num > 0)
        outputs.b_particle_plot = 1;
    end
    if (defs.sim_type == 2 || defs.c_particle.initial_num + defs.c_particle.boundary_num > 0)
        outputs.c_particle_plot = 1;
    end
    
    if (defs.btc_comparison == 3)
        outputs.A.cu_BTC_rel(2,:) = (outputs.A.cu_BTC_rel(2,:) * defs.a_particle.total_num) / (max(outputs.A.cu_BTC_rel(2,:) * defs.a_particle.total_num));
        outputs.B.cu_BTC_rel(2,:) = (outputs.B.cu_BTC_rel(2,:) * defs.b_particle.total_num) / (max(outputs.B.cu_BTC_rel(2,:) * defs.b_particle.total_num));
        outputs.C.cu_BTC_rel(2,:) = (outputs.C.cu_BTC_rel(2,:) * defs.c_particle.total_num) / (max(outputs.C.cu_BTC_rel(2,:) * defs.c_particle.total_num));
    %% uncomment this code if you want to normalize btc by the output particles and not not by total particles        
    % else    
    %     outputs.A.cu_BTC_rel(2,:) = outputs.A.cu_BTC(2,:)/max(outputs.A.cu_BTC(2,:));
    %     outputs.B.cu_BTC_rel(2,:) = outputs.B.cu_BTC(2,:)/max(outputs.B.cu_BTC(2,:));
    %     outputs.C.cu_BTC_rel(2,:) = outputs.C.cu_BTC(2,:)/max(outputs.C.cu_BTC(2,:));
    end
    
    % calculating BTC by derivating cumaltive
    outputs.A.BTC(1,:) = outputs.A.cu_BTC(1,:);
    outputs.A.BTC(2,1) = 0;
    outputs.A.BTC(2,2:end) = diff(outputs.A.cu_BTC(2,:))/defs.delta_t;
    outputs.A.BTC_rel(1,:) = outputs.A.cu_BTC_rel(1,:);
    outputs.A.BTC_rel(2,1) = 0;
    outputs.A.BTC_rel(2,2:end) = diff(outputs.A.cu_BTC_rel(2,:))/defs.delta_t;
    outputs.B.BTC(1,:) = outputs.B.cu_BTC(1,:);
    outputs.B.BTC(2,1) = 0;
    outputs.B.BTC(2,2:end) = diff(outputs.B.cu_BTC(2,:))/defs.delta_t;
    outputs.B.BTC_rel(1,:) = outputs.B.cu_BTC_rel(1,:);
    outputs.B.BTC_rel(2,1) = 0;
    outputs.B.BTC_rel(2,2:end) = diff(outputs.B.cu_BTC_rel(2,:))/defs.delta_t;
    outputs.C.BTC(1,:) = outputs.C.cu_BTC(1,:);
    outputs.C.BTC(2,1) = 0;
    outputs.C.BTC(2,2:end) = diff(outputs.C.cu_BTC(2,:))/defs.delta_t;
    outputs.C.BTC_rel(1,:) = outputs.C.cu_BTC_rel(1,:);
    outputs.C.BTC_rel(2,1) = 0;
    outputs.C.BTC_rel(2,2:end) = diff(outputs.C.cu_BTC_rel(2,:))/defs.delta_t;
    
    
    % removing first step from BTCs (zero time)
    outputs.A.BTC = outputs.A.BTC(:,2:length(outputs.A.BTC));
    outputs.B.BTC = outputs.B.BTC(:,2:length(outputs.B.BTC));
    outputs.C.BTC = outputs.C.BTC(:,2:length(outputs.C.BTC));
    outputs.A.cu_BTC = outputs.A.cu_BTC(:,2:length(outputs.A.cu_BTC));
    outputs.B.cu_BTC = outputs.B.cu_BTC(:,2:length(outputs.B.cu_BTC));
    outputs.C.cu_BTC = outputs.C.cu_BTC(:,2:length(outputs.C.cu_BTC));    
    outputs.A.BTC_rel = outputs.A.BTC_rel(:,2:length(outputs.A.BTC_rel));
    outputs.B.BTC_rel = outputs.B.BTC_rel(:,2:length(outputs.B.BTC_rel));
    outputs.C.BTC_rel = outputs.C.BTC_rel(:,2:length(outputs.C.BTC_rel));    
    outputs.A.cu_BTC_rel = outputs.A.cu_BTC_rel(:,2:length(outputs.A.cu_BTC_rel));
    outputs.B.cu_BTC_rel = outputs.B.cu_BTC_rel(:,2:length(outputs.B.cu_BTC_rel));
    outputs.C.cu_BTC_rel = outputs.C.cu_BTC_rel(:,2:length(outputs.C.cu_BTC_rel));
	
	
	% calculating total particles at t
    outputs.A.TOTAL_AT_t_rel(1,:) = outputs.A.TOTAL_AT_t(1,:);
	outputs.A.TOTAL_AT_t_rel(2,:) = outputs.A.TOTAL_AT_t(2,:) / max(outputs.A.TOTAL_AT_t(2,:));
    outputs.B.TOTAL_AT_t_rel(1,:) = outputs.B.TOTAL_AT_t(1,:);
	outputs.B.TOTAL_AT_t_rel(2,:) = outputs.B.TOTAL_AT_t(2,:) / max(outputs.B.TOTAL_AT_t(2,:));
    outputs.C.TOTAL_AT_t_rel(1,:) = outputs.C.TOTAL_AT_t(1,:);
	outputs.C.TOTAL_AT_t_rel(2,:) = outputs.C.TOTAL_AT_t(2,:) / max(outputs.C.TOTAL_AT_t(2,:));	
    outputs.A.DN_AT_t(1,:) = outputs.A.TOTAL_AT_t(1,2:end);
    outputs.A.DN_AT_t(2,:) = diff(outputs.A.TOTAL_AT_t(2,:));
    outputs.A.DN_AT_t(1,1) = 0; outputs.A.DN_AT_t(2,1) = 0;
    outputs.B.DN_AT_t(1,:) = outputs.B.TOTAL_AT_t(1,2:end);
	outputs.B.DN_AT_t(2,:) = diff(outputs.B.TOTAL_AT_t(2,:));
    outputs.B.DN_AT_t(1,1) = 0; outputs.B.DN_AT_t(2,1) = 0;
    outputs.C.DN_AT_t(1,:) = outputs.C.TOTAL_AT_t(1,2:end);
	outputs.C.DN_AT_t(2,:) = diff(outputs.C.TOTAL_AT_t(2,:));
    outputs.C.DN_AT_t(1,1) = 0; outputs.C.DN_AT_t(2,1) = 0;
    outputs.A.DN_AT_t_rel(1,:) = outputs.A.TOTAL_AT_t(1,2:end);
	outputs.A.DN_AT_t_rel(2,:) = diff(outputs.A.TOTAL_AT_t_rel(2,:));
    outputs.A.DN_AT_t_rel(1,1) = 0; outputs.A.DN_AT_t_rel(2,1) = 0;
    outputs.B.DN_AT_t_rel(1,:) = outputs.B.TOTAL_AT_t(1,2:end);
	outputs.B.DN_AT_t_rel(2,:) = diff(outputs.B.TOTAL_AT_t_rel(2,:));
    outputs.B.DN_AT_t_rel(1,1) = 0; outputs.B.DN_AT_t_rel(2,1) = 0;
    outputs.C.DN_AT_t_rel(1,:) = outputs.C.TOTAL_AT_t(1,2:end);
	outputs.C.DN_AT_t_rel(2,:) = diff(outputs.C.TOTAL_AT_t_rel(2,:));
    outputs.C.DN_AT_t_rel(1,1) = 0; outputs.C.DN_AT_t_rel(2,1) = 0;
	
	
	% removing first step from Totals (zero time)
	outputs.A.TOTAL_AT_t_rel = outputs.A.TOTAL_AT_t_rel(:,2:end);
	outputs.B.TOTAL_AT_t_rel = outputs.B.TOTAL_AT_t_rel(:,2:end);
	outputs.C.TOTAL_AT_t_rel = outputs.C.TOTAL_AT_t_rel(:,2:end);
	outputs.A.TOTAL_AT_t = outputs.A.TOTAL_AT_t(:,2:end);
	outputs.B.TOTAL_AT_t = outputs.B.TOTAL_AT_t(:,2:end);
	outputs.C.TOTAL_AT_t = outputs.C.TOTAL_AT_t(:,2:end);
    
    outputs.extent_of_reaction = outputs.extent_of_reaction(:,2:end);

    
    % reaction rate calculation
    outputs.extent_of_reaction_rel(1,:) = outputs.extent_of_reaction(1,:);
    outputs.extent_of_reaction_rel(2,:) = outputs.extent_of_reaction(2,:)/max(outputs.extent_of_reaction(2,:));
    outputs.reaction_rate(1,:) = outputs.extent_of_reaction(1,2:end);
    outputs.reaction_rate(2,:) = diff(outputs.extent_of_reaction(2,:));
    outputs.reaction_rate(1,1) = 0; outputs.reaction_rate(2,1) = 0;
    outputs.reaction_rate_rel(1,:) = outputs.extent_of_reaction_rel(1,2:end);
    outputs.reaction_rate_rel(2,:) = diff(outputs.extent_of_reaction_rel(2,:));
    outputs.reaction_rate_rel(1,1) = 0; outputs.reaction_rate_rel(2,1) = 0;    
    
        % prepering vectors to compare simulation to experiment    
    if defs.btc_comparison == 1 || defs.btc_comparison == 2 || defs.output_btc_type == 1
        
%         if length(inputs.exp_smooth_time)<length(inputs.exp_smooth_cu_time)
%             inputs.exp_smooth_cu_btc = inputs.exp_smooth_cu_btc(1:end-1);
%             inputs.exp_smooth_cu_time = inputs.exp_smooth_cu_time(1:end-1);
%         end
        
        inputs.exp_time_min = inputs.exp_time/60;
        inputs.exp_cu_time_min = inputs.exp_cu_time/60;

        sim_comp_factor = inputs.sample_time/defs.delta_t;
        rev_sim_comp_factor = 1/sim_comp_factor;

        inputs.exp_btc_comp = inputs.exp_resamp_btc;
        inputs.exp_cu_btc_comp = inputs.exp_resamp_cu_btc;
        inputs.exp_time_comp = inputs.exp_resamp_time;
        inputs.exp_cu_time_comp = inputs.exp_resamp_cu_time;
        
        if sim_comp_factor > 1
            outputs.B.BTC = outputs.B.BTC(:,1:sim_comp_factor:end);
            outputs.B.cu_BTC = outputs.B.cu_BTC(:,1:sim_comp_factor:end);            
            outputs.B.BTC_rel = outputs.B.BTC_rel(:,1:sim_comp_factor:end);
            outputs.B.cu_BTC_rel = outputs.B.cu_BTC_rel(:,1:sim_comp_factor:end);
        elseif sim_comp_factor < 1
            inputs.exp_btc_comp = inputs.exp_resamp_btc(1:rev_sim_comp_factor:end);
            inputs.exp_cu_btc_comp = inputs.exp_resamp_cu_btc(1:rev_sim_comp_factor:end);
            inputs.exp_time_comp = inputs.exp_resamp_time(1:rev_sim_comp_factor:end);
            inputs.exp_cu_time_comp = inputs.exp_resamp_cu_time(1:rev_sim_comp_factor:end);
        end
        
        if length(inputs.exp_btc_comp) > length(outputs.B.BTC_rel)
            inputs.exp_time_comp = inputs.exp_time_comp(1:length(outputs.B.BTC_rel));
            inputs.exp_cu_time_comp = inputs.exp_cu_time_comp(1:length(outputs.B.BTC_rel));            
            inputs.exp_btc_comp = inputs.exp_btc_comp(1:length(outputs.B.BTC_rel));
            inputs.exp_cu_btc_comp = inputs.exp_cu_btc_comp(1:length(outputs.B.BTC_rel));
        elseif length(inputs.exp_btc_comp) < length(outputs.B.BTC_rel)
            outputs.B.BTC = outputs.B.BTC(:,1:length(inputs.exp_btc_comp));
            outputs.B.cu_BTC = outputs.B.cu_BTC(:,1:length(inputs.exp_btc_comp));
            outputs.B.BTC_rel = outputs.B.BTC_rel(:,1:length(inputs.exp_btc_comp));
            outputs.B.cu_BTC_rel = outputs.B.cu_BTC_rel(:,1:length(inputs.exp_btc_comp));
        end
        
        outputs.time_vector = outputs.B.BTC_rel(1,:);
    end

        % creating smooth BTCs using sgolay
    outputs.A.BTC_rel_smooth = sgolayfilt(outputs.A.BTC_rel(2,:),defs.sgol_order,defs.sgol_fl);
    outputs.A.cu_BTC_rel_smooth = sgolayfilt(outputs.A.cu_BTC_rel(2,:),defs.sgol_order,defs.sgol_fl);
    outputs.B.BTC_rel_smooth = sgolayfilt(outputs.B.BTC_rel(2,:),defs.sgol_order,defs.sgol_fl);
    outputs.B.cu_BTC_rel_smooth = sgolayfilt(outputs.B.cu_BTC_rel(2,:),defs.sgol_order,defs.sgol_fl);
    outputs.C.BTC_rel_smooth = sgolayfilt(outputs.C.BTC_rel(2,:),defs.sgol_order,defs.sgol_fl);
    outputs.C.cu_BTC_rel_smooth = sgolayfilt(outputs.C.cu_BTC_rel(2,:),defs.sgol_order,defs.sgol_fl);
    
    
    outputs.time_vector_mins = outputs.time_vector/60;

end