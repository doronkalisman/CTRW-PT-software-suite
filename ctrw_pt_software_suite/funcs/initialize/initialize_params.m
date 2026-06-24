function [defs,sim,inputs,outputs] = initialize_params(defs, inputs, iii)

	defs.run_hour = str2num(datestr(now,'HH'));
	defs.run_min = str2num(datestr(now,'MM'));
    
    outputs.A.BTC = [0;0];
    outputs.B.BTC = [0;0];
    outputs.C.BTC = [0;0];
    outputs.A.BTC_rel = [0;0];
    outputs.B.BTC_rel = [0;0];
    outputs.C.BTC_rel = [0;0];
    outputs.A.cu_BTC = [0;0];
    outputs.B.cu_BTC = [0;0];
    outputs.C.cu_BTC = [0;0];
    outputs.A.cu_BTC_rel = [0;0];
    outputs.B.cu_BTC_rel = [0;0];
    outputs.C.cu_BTC_rel = [0;0];
	
	outputs.A.TOTAL_AT_t = [0;0];
	outputs.B.TOTAL_AT_t = [0;0];
	outputs.C.TOTAL_AT_t = [0;0];
    
    outputs.extent_of_reaction = [0;0];

    sim.A_particle.total_cross = 0;
    sim.B_particle.total_cross = 0;
    sim.C_particle.total_cross = 0;
    sim.A_particle.total_removed = 0;
    sim.B_particle.total_removed = 0;
    sim.C_particle.total_removed = 0;

    sim.A_particle.new_injected_num = 0;
    sim.B_particle.new_injected_num = 0;
    sim.C_particle.new_injected_num = 0;

    sim.A_particle.total_injected_num = 0;
    sim.B_particle.total_injected_num = 0;
    sim.C_particle.total_injected_num = 0;
    
	sim.A_particle.total_reacted = 0;
	sim.B_particle.total_reacted = 0;
	sim.C_particle.total_reacted = 0;

	sim.C_particle.before_reaction = 0;
	sim.C_particle.new_produced = 0;
	
	sim.A_particle.total_produced = 0;
	sim.B_particle.total_produced = 0;
	sim.C_particle.total_produced = 0;
    
    outputs.a_particle_plot = 0;
    outputs.b_particle_plot = 0;
    outputs.c_particle_plot = 0;    
    
	mkdir(defs.last_output_dir);
	mkdir(strcat(defs.last_output_dir,'data\'));
	mkdir(strcat(defs.last_output_dir,'figs\'));

	defs.btc_data_dir = strcat(defs.last_output_dir,'data\BTC\');
	defs.coords_data_dir = strcat(defs.last_output_dir,'data\coords\');
	mkdir(defs.btc_data_dir);
	mkdir(defs.coords_data_dir);
	mkdir(strcat(defs.btc_data_dir,'A\'));
	mkdir(strcat(defs.btc_data_dir,'B\'));
	mkdir(strcat(defs.btc_data_dir,'C\'));
	mkdir(strcat(defs.coords_data_dir,'A\'));
	mkdir(strcat(defs.coords_data_dir,'B\'));
	mkdir(strcat(defs.coords_data_dir,'C\'));

	defs.A_coords_data_dir = strcat(defs.coords_data_dir,'A\');
	defs.B_coords_data_dir = strcat(defs.coords_data_dir,'B\');
	defs.C_coords_data_dir = strcat(defs.coords_data_dir,'C\');
    
    defs.A_btc_data_dir = strcat(defs.btc_data_dir,'A\');
    defs.B_btc_data_dir = strcat(defs.btc_data_dir,'B\');
    defs.C_btc_data_dir = strcat(defs.btc_data_dir,'C\');

	defs.last_output_metadata = strcat(defs.last_output_dir,'data\',strcat('data_',defs.run_date,'.csv'));
	defs.last_output_plot = strcat(defs.last_output_dir,'figs\',strcat('plot_',defs.run_date));

	defs.last_output_btc_fig = strcat(defs.last_output_dir,'figs\',strcat('btc_',defs.run_date,'.fig'));
    defs.last_output_raw_btc_fig = strcat(defs.last_output_dir,'figs\',strcat('raw_btc_',defs.run_date,'.fig'));
	defs.last_output_btc_vol_fig = strcat(defs.last_output_dir,'figs\',strcat('btc_vol_',defs.run_date,'.fig'));
	defs.last_output_raw_btc_vol_fig = strcat(defs.last_output_dir,'figs\',strcat('raw_btc_vol_',defs.run_date,'.fig'));
    defs.last_output_cu_btc_fig = strcat(defs.last_output_dir,'figs\',strcat('cu_btc_',defs.run_date,'.fig'));
    defs.last_output_raw_cu_btc_fig = strcat(defs.last_output_dir,'figs\',strcat('raw_cu_btc_',defs.run_date,'.fig'));
	defs.last_output_smooth_btc_fig = strcat(defs.last_output_dir,'figs\',strcat('smooth_btc_',defs.run_date,'.fig'));
	defs.last_output_smooth_cu_btc_fig = strcat(defs.last_output_dir,'figs\',strcat('smooth_cu_btc_',defs.run_date,'.fig'));
	defs.last_output_btc_semi_fig = strcat(defs.last_output_dir,'figs\',strcat('btc_',defs.run_date,'_semi.fig'));
	defs.last_output_cu_btc_semi_fig = strcat(defs.last_output_dir,'figs\',strcat('cu_btc_',defs.run_date,'_semi.fig'));
	defs.last_output_smooth_btc_semi_fig = strcat(defs.last_output_dir,'figs\',strcat('smooth_btc_',defs.run_date,'_semi.fig'));
	defs.last_output_smooth_cu_btc_semi_fig = strcat(defs.last_output_dir,'figs\',strcat('smooth_cu_btc_',defs.run_date,'_semi.fig'));
	defs.last_output_btc_loglog_fig = strcat(defs.last_output_dir,'figs\',strcat('btc_',defs.run_date,'_loglog.fig'));
	defs.last_output_cu_btc_loglog_fig = strcat(defs.last_output_dir,'figs\',strcat('cu_btc_',defs.run_date,'_loglog.fig'));
    defs.last_output_smooth_btc_loglog_fig = strcat(defs.last_output_dir,'figs\',strcat('smooth_btc_',defs.run_date,'_loglog.fig'));
	defs.last_output_smooth_cu_btc_loglog_fig = strcat(defs.last_output_dir,'figs\',strcat('smooth_cu_btc_',defs.run_date,'_loglog.fig'));
	defs.last_output_total_fig = strcat(defs.last_output_dir,'figs\',strcat('total_',defs.run_date,'.fig'));
	defs.last_output_dn_fig = strcat(defs.last_output_dir,'figs\',strcat('dn_',defs.run_date,'.fig'));
    defs.last_output_extent_of_reaction_fig = strcat(defs.last_output_dir,'figs\',strcat('extent_of_reaction_',defs.run_date,'.fig'));
    defs.last_reaction_rate_fig = strcat(defs.last_output_dir,'figs\',strcat('reaction_rate_',defs.run_date,'.fig'));
    
	defs.last_output_btc_jpg = strcat(defs.last_output_dir,'figs\',strcat('btc_',defs.run_date,'.jpg'));
    defs.last_output_raw_btc_jpg = strcat(defs.last_output_dir,'figs\',strcat('raw_btc_',defs.run_date,'.jpg'));
	defs.last_output_btc_vol_jpg = strcat(defs.last_output_dir,'figs\',strcat('btc_vol_',defs.run_date,'.jpg'));
	defs.last_output_raw_btc_vol_jpg = strcat(defs.last_output_dir,'figs\',strcat('raw_btc_vol_',defs.run_date,'.jpg'));
    defs.last_output_cu_btc_jpg = strcat(defs.last_output_dir,'figs\',strcat('cu_btc_',defs.run_date,'.jpg'));
    defs.last_output_raw_cu_btc_jpg = strcat(defs.last_output_dir,'figs\',strcat('raw_cu_btc_',defs.run_date,'.jpg'));
	defs.last_output_smooth_btc_jpg = strcat(defs.last_output_dir,'figs\',strcat('smooth_btc_',defs.run_date,'.jpg'));
	defs.last_output_smooth_cu_btc_jpg = strcat(defs.last_output_dir,'figs\',strcat('smooth_cu_btc_',defs.run_date,'.jpg'));
	defs.last_output_btc_semi_jpg = strcat(defs.last_output_dir,'figs\',strcat('btc_',defs.run_date,'_semi.jpg'));
	defs.last_output_cu_btc_semi_jpg = strcat(defs.last_output_dir,'figs\',strcat('cu_btc_',defs.run_date,'_semi.jpg'));
	defs.last_output_smooth_btc_semi_jpg = strcat(defs.last_output_dir,'figs\',strcat('smooth_btc_',defs.run_date,'_semi.jpg'));
	defs.last_output_smooth_cu_btc_semi_jpg = strcat(defs.last_output_dir,'figs\',strcat('smooth_cu_btc_',defs.run_date,'_semi.jpg'));
	defs.last_output_btc_loglog_jpg = strcat(defs.last_output_dir,'figs\',strcat('btc_',defs.run_date,'_loglog.jpg'));
	defs.last_output_cu_btc_loglog_jpg = strcat(defs.last_output_dir,'figs\',strcat('cu_btc_',defs.run_date,'_loglog.jpg'));
    defs.last_output_smooth_btc_loglog_jpg = strcat(defs.last_output_dir,'figs\',strcat('smooth_btc_',defs.run_date,'_loglog.jpg'));
	defs.last_output_smooth_cu_btc_loglog_jpg = strcat(defs.last_output_dir,'figs\',strcat('smooth_cu_btc_',defs.run_date,'_loglog.jpg'));
	defs.last_output_total_jpg = strcat(defs.last_output_dir,'figs\',strcat('total_',defs.run_date,'.jpg'));
	defs.last_output_dn_jpg = strcat(defs.last_output_dir,'figs\',strcat('dn_',defs.run_date,'.jpg'));
    defs.last_output_extent_of_reaction_jpg = strcat(defs.last_output_dir,'figs\',strcat('extent_of_reaction_',defs.run_date,'.jpg'));
    defs.last_output_reaction_rate_jpg = strcat(defs.last_output_dir,'figs\',strcat('reaction_rate_',defs.run_date,'.jpg'));

	defs.last_output_dis_btc = strcat(defs.last_output_dir,'figs\',strcat('discharge_btc_',defs.run_date,'.fig'));
	defs.last_output_rel_dis_btc = strcat(defs.last_output_dir,'figs\',strcat('relative_btc_',defs.run_date,'.fig'));

	defs.last_output_opt_log = strcat(defs.last_output_dir,'opt_log.txt');    

    if defs.btc_comparison == 1 || defs.btc_comparison == 2 || defs.output_btc_type == 1

        load ('input/exp_comp/exp_btc.mat');
       
        inputs.exp_cu_btc = cu_btc_rel;
        inputs.exp_btc = btc_rel;
        inputs.exp_time = btc_time;
        inputs.exp_cu_time = btc_time;
        
        inputs.exp_resamp_cu_btc = resamp_cu_btc_rel;
        inputs.exp_resamp_btc = resamp_btc_rel;
        inputs.exp_resamp_time = resamp_btc_time;
        inputs.exp_resamp_cu_time = resamp_btc_time;
        
        inputs.max_mass = max_mass;
        inputs.sample_time = sample_time;
    end	
    
    if strcmp(defs.b_particle.initial_method,'shape')
		inputs.wid_pad = 0;
		inputs.len_pad = 0;
		load ('input/exp_comp/initial_conc_matrix.mat');
		if defs.system_width > size(new_c_map,1)
			inputs.wid_pad = defs.system_width-size(new_c_map,1);
		end
		if defs.system_length > size(new_c_map,2) 
			inputs.len_pad = defs.system_length-size(new_c_map,2);
		end

		inputs.initial_conc_matrix = padarray(new_c_map,[inputs.wid_pad inputs.len_pad],'post');
		inputs.initial_conc_matrix = inputs.initial_conc_matrix(1:defs.system_width,1:defs.system_length);
		
    end
    
	if strcmp(defs.b_particle.boundary_method,'rain_func')
		[defs,inputs,outputs] = rain_func(defs,inputs,outputs);
	end
	
        % Calculating boundary particles per iteration
	defs.a_particle.per_iteration = round((defs.a_particle.boundary_num*defs.a_particle.boundary_conc)/((defs.a_particle.boundary_time(2)-defs.a_particle.boundary_time(1))/defs.delta_t));
	defs.b_particle.per_iteration = round((defs.b_particle.boundary_num*defs.b_particle.boundary_conc)/((defs.b_particle.boundary_time(2)-defs.b_particle.boundary_time(1))/defs.delta_t));
	defs.c_particle.per_iteration = round((defs.c_particle.boundary_num*defs.c_particle.boundary_conc)/((defs.c_particle.boundary_time(2)-defs.c_particle.boundary_time(1))/defs.delta_t));    



end

