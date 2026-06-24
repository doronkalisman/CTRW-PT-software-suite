function rmse = optimize_sim(fit_par,main_defs,main_sim,main_inputs,main_outputs)

    defs = main_defs;
    sim = main_sim;
    inputs = main_inputs;
    outputs = main_outputs;
    
    defs.v_psi = fit_par(1);
    defs.beta  = fit_par(2);
    defs.d_psi = fit_par(3);
    defs.tau   = fit_par(4);
    defs.sigma = fit_par(5);
    
    fprintf('v = %6.4e , d =  %6.4e , beta =  %6.4f , tau2 =  %6.4e and sigma = %6.4f \n',defs.v_psi,defs.d_psi,defs.beta,defs.tau,defs.sigma);    
    fileID = fopen(defs.last_output_opt_log,'a');
    fprintf(fileID,'v = %6.4e , d =  %6.4e , beta =  %6.4f , tau2 =  %6.4e and sigma = %6.4f \n',defs.v_psi,defs.d_psi,defs.beta,defs.tau,defs.sigma);
    fclose(fileID);
    
    [sim,outputs] = direct_sim(1,defs,sim,inputs,outputs);
    
    [inputs,outputs] = prepare_for_output(defs,sim,inputs,outputs);
    
    outputs = calc_rmse(defs,inputs,outputs);
    rmse = outputs.rmse;
    

    fprintf('rmse = %6.4e \n',rmse);
    fileID = fopen(defs.last_output_opt_log,'a');
    fprintf(fileID,'rmse = %6.4e \n',rmse);
    fclose(fileID);    

end

