function [defs,inputs,outputs] = rain_func(defs,inputs,outputs)

            % original sampling rate
		row_num = floor((defs.t_final/defs.samp_time)+1);
		
                % load data
        if defs.karst_time_per == "2016"
            load ('input/karst_rain/2016_rain.txt');    % in units of L measured after time interval		
            rain = X2016_rain(1:row_num);
            all_rain = X2016_rain(1:end);
            clear X2016_rain;		

            load ('input/karst_rain/2016_dis.txt');     % in units of L/s (intensity) measured AT time interval
            discharge = X2016_dis(1:row_num);
            all_discharge = X2016_dis(1:end);
            clear X2016_dis;
        elseif defs.karst_time_per == "2016_0308"
            load ('input/karst_rain/2016_rain_0308.txt');    % in units of L measured after time interval		
            rain = X2016_rain_0308(1:row_num);
            all_rain = X2016_rain_0308(1:end);
            clear X2016_rain_0308;		

            load ('input/karst_rain/2016_dis_0308.txt');     % in units of L/s (intensity) measured AT time interval
            discharge = X2016_dis_0308(1:row_num);
            all_discharge = X2016_dis_0308(1:end);
            clear X2016_dis_0308;
        elseif defs.karst_time_per == "2016_0808"
            load ('input/karst_rain/2016_rain_0808.txt');    % in units of L measured after time interval		
            rain = X2016_rain_0808(1:row_num);
            all_rain = X2016_rain_0808(1:end);
            clear X2016_rain_0808;		

            load ('input/karst_rain/2016_dis_0808.txt');     % in units of L/s (intensity) measured AT time interval
            discharge = X2016_dis_0808(1:row_num);
            all_discharge = X2016_dis_0808(1:end);
            clear X2016_dis_0808;
        elseif defs.karst_time_per == "2017_1908"
            load ('input/karst_rain/2017_rain_1908.txt');    % in units of L measured after time interval		
            rain = X2017_rain_1908(1:row_num);
            all_rain = X2017_rain_1908(1:end);
            clear X2017_rain_1908;		

            load ('input/karst_rain/2017_dis_1908.txt');     % in units of L/s (intensity) measured AT time interval
            discharge = X2017_dis_1908(1:row_num);
            all_discharge = X2017_dis_1908(1:end);
            clear X2017_dis_1908;
        elseif defs.karst_time_per == "2018_1408"
            load ('input/karst_rain/2018_rain_1408.txt');    % in units of L measured after time interval		
            rain = X2018_rain_1408(1:row_num);
            all_rain = X2018_rain_1408(1:end);
            clear X2018_rain_1408;		

            load ('input/karst_rain/2018_dis_1408.txt');     % in units of L/s (intensity) measured AT time interval
            discharge = X2018_dis_1408(1:row_num);
            all_discharge = X2018_dis_1408(1:end);
            clear X2018_dis_1408;    
        elseif defs.karst_time_per == "2017"
            load ('input/karst_rain/2017_rain.txt');    % in units of L measured after time interval		
            rain = X2017_rain(1:row_num);
            all_rain = X2017_rain(1:end);
            clear X2017_rain;		

            load ('input/karst_rain/2017_dis.txt');     % in units of L/s (intensity) measured AT time interval
            discharge = X2017_dis(1:row_num);
            all_discharge = X2017_dis(1:end);
            clear X2017_dis;
        elseif defs.karst_time_per == "2018"
            load ('input/karst_rain/2018_rain.txt');    % in units of L measured after time interval		
            rain = X2018_rain(1:row_num);
            all_rain = X2018_rain(1:end);
            clear X2018_rain;		

            load ('input/karst_rain/2018_dis.txt');     % in units of L/s (intensity) measured AT time interval
            discharge = X2018_dis(1:row_num);
            all_discharge = X2018_dis(1:end);
            clear X2018_dis;            
        end            

            % create original and new time vectors - in seconds
		rain_times = (0:defs.karst_samp_time:length(rain)*defs.karst_samp_time-1)';
		new_rain_times = (0:defs.delta_t:defs.t_final)';
        
		all_rain_times = (0:defs.karst_samp_time:length(all_rain)*defs.karst_samp_time-1)';
		new_all_rain_times = (0:defs.delta_t:defs.t_final)';        
		
		rain_s = rain/defs.karst_samp_time; % rain in L/s units
        rain_sm = rain_s;
        rain_times_sm = rain_times;
        
            % optional - these lines are used to shift the rain intensity to
            % describe the mean between measuring points to create a more
            % realistic rain pattern		
	    rain_sm = mean([rain_s(1:end-1)';rain_s(2:end)'])';
	    rain_sm = vertcat(rain_s(1), rain_sm);
		rain_sm(end+1) = rain_s(end);
		rain_times_sm = mean([rain_times(1:end-1)';rain_times(2:end)'])';
		rain_times_sm = vertcat(0, rain_times_sm);
		rain_times_sm(end+1) = rain_times_sm(end)+(defs.karst_samp_time)/2;
                
            % resample rain data to new desired time
		tsin = timeseries(rain_sm,rain_times_sm);
		tsout = resample(tsin,new_rain_times);
		new_rain = tsout.Data;  % intensity: L/s

            % resample discharge data to new desired time
		tsin2 = timeseries(discharge,rain_times);
		tsout2 = resample(tsin2,new_rain_times);
		new_discharge = tsout2.Data;  % intensity: L/s

            % calculate background discharge to use as background recharge
        background_dis = min(new_discharge); % L/s

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% all rain calc %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    	all_rain_s = all_rain/defs.karst_samp_time; % rain in L/s units
        all_rain_sm = all_rain_s;
        all_rain_times_sm = all_rain_times;
        
	    all_rain_sm = mean([all_rain_s(1:end-1)';all_rain_s(2:end)'])';
	    all_rain_sm = vertcat(all_rain_s(1), all_rain_sm);
		all_rain_sm(end+1) = all_rain_s(end);
		all_rain_times_sm = mean([all_rain_times(1:end-1)';all_rain_times(2:end)'])';
		all_rain_times_sm = vertcat(0, all_rain_times_sm);
		all_rain_times_sm(end+1) = all_rain_times_sm(end)+(defs.karst_samp_time)/2;
        
		tsin = timeseries(all_rain_sm,all_rain_times_sm);
		tsout = resample(tsin,new_all_rain_times);
		all_new_rain = tsout.Data;  % intensity: L/s

		tsin2 = timeseries(all_discharge,all_rain_times);
		tsout2 = resample(tsin2,new_all_rain_times);
		all_new_discharge = tsout2.Data;  % intensity: L/s
        
            % calculate background discharge to use as background recharge
        all_background_dis = min(all_new_discharge); % L/s        
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% all rain calc end %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%        

        
% ---------------------------residence time----------------------- 

            % option 1:
            % 1. calc residence time using time shift between maximum rain and
            % maximum discharge
        [max_rain_val,max_rain_ind] = max(new_rain);
		[max_dis_val,max_dis_ind] = max(new_discharge);
		residence_time = (new_rain_times(max_dis_ind) - new_rain_times(max_rain_ind));

            % option 2:
            % 2. calc residence time using cross correlation between the
            % discharge and the average rain
%             rain_2016 = rain_2016/samp_time; % L/s [time interval of 900sec]
%             [correlation_val , lags] = xcorr(discharge_2016 , rain_2016); % cross correlation
%             [maximun_correlation , index_of_max_cor] = max(correlation_val); % finding the maximun correlation value
%             max_lag = lags(index_of_max_cor); % find the lag of the maximum correlation value
%             residence_time = max_lag * samp_time ; 

            % option 3:
            % 3. hard coded value
        % residence_time = 6*60*60;
%---------------------------------------------------------------------------------         
            % normalize the recharge capacity - use the first line if you
            % want to normalize for specific time period only
%         new_rain=new_rain*sum(new_discharge-background_dis)/sum(new_rain); %
        new_rain=new_rain*sum(all_new_discharge-all_background_dis)/sum(all_new_rain);
		
            % combined recharge
        comb_recharge = background_dis + new_rain;
        all_comb_recharge = all_background_dis + all_new_rain;
        
            % calculate volumes
		comb_recharge_vol = sum(comb_recharge*defs.delta_t); % total volume of reachrge including background and rain
        all_comb_recharge_vol = sum(all_comb_recharge*defs.delta_t); % total volume of reachrge including background and rain
		background_vol = background_dis * residence_time;    % total background - exists before the simulation starts
        all_background_vol = all_background_dis * residence_time;    % total background - exists before the simulation starts
		
            % calculate volume per B particle
        outputs.vol_per_part = (comb_recharge_vol+background_vol) / defs.b_particle.total_num;

            % re-calculate number of B particles
		defs.b_particle.initial_num  = round(background_vol / outputs.vol_per_part);
		defs.b_particle.boundary_num = round(comb_recharge_vol / outputs.vol_per_part);
		defs.b_particle.total_num = defs.b_particle.initial_num+defs.b_particle.boundary_num;
     
			% put into inputs struct the recharge and discharge (norm and
			% non-norm)
        inputs.recharge = comb_recharge;    
        sum_recharge = sum(comb_recharge)*defs.delta_t;
		inputs.norm_recharge = comb_recharge/sum_recharge;
        inputs.discharge = new_discharge;
        sum_dis = sum(new_discharge)*defs.delta_t;
		inputs.norm_discharge = new_discharge/sum_dis;
		
		inputs.vol_per_part = outputs.vol_per_part;

end