function outputs = calc_rmse(defs,inputs,outputs)
	
	rmse = 0;
    
    if defs.smooth_btc == 1
        sim_btc = outputs.B.BTC_rel_smooth;
        sim_cu_btc = outputs.B.cu_BTC_rel_smooth;
    else
        sim_btc = outputs.B.BTC_rel(2,:);
        sim_cu_btc = outputs.B.cu_BTC_rel(2,:);
    end
	
    if defs.btc_comparison == 1
		exp_btc_compare = inputs.exp_btc_comp';
		sim_comp = sim_btc;
		exp_diffs = sim_comp-exp_btc_compare;
		rmse = sqrt(sum(exp_diffs.^2)/length(exp_diffs));
    elseif defs.btc_comparison == 2
		exp_btc_compare = inputs.exp_cu_btc_comp';
		sim_comp = sim_cu_btc;
		exp_diffs = sim_comp-exp_btc_compare;
		rmse = sqrt(sum(exp_diffs.^2)/length(exp_diffs));
    elseif defs.btc_comparison == 3
		vol_sim_btc = sim_btc*outputs.vol_per_part/defs.delta_t;
		exp_diffs = vol_sim_btc-inputs.discharge';
		rmse = sqrt(sum(exp_diffs.^2)/length(exp_diffs));
    end

    outputs.rmse = rmse;


end