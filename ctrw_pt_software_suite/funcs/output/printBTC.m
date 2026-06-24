function printBTC(defs,sim,inputs,outputs)

colors = defs.colors;   % Prepare colors
leg_loc = 'northeast';%'southwest';

if defs.output_btc_type == 0
    %% plotting regular sim
    
        % prepare legend
    btc_legend = {};
    if outputs.a_particle_plot
        btc_legend = [btc_legend,'A particles'];
    end
    if outputs.b_particle_plot
        btc_legend = [btc_legend,'B particles'];
    end
    if outputs.c_particle_plot
        btc_legend = [btc_legend,'C particles'];
    end
    
    if defs.smooth_btc == 1
        sim_btc_A = outputs.A.BTC_rel_smooth;
        sim_cu_btc_A = outputs.A.cu_BTC_rel_smooth;
        sim_btc_B = outputs.B.BTC_rel_smooth;
        sim_cu_btc_B = outputs.B.cu_BTC_rel_smooth;
        sim_btc_C = outputs.C.BTC_rel_smooth;
        sim_cu_btc_C = outputs.C.cu_BTC_rel_smooth;        
    else
        sim_btc_A = outputs.A.BTC_rel(2,:);
        sim_cu_btc_A = outputs.A.cu_BTC_rel(2,:);
        sim_btc_B = outputs.B.BTC_rel(2,:);
        sim_cu_btc_B = outputs.B.cu_BTC_rel(2,:);
        sim_btc_C = outputs.C.BTC_rel(2,:);
        sim_cu_btc_C = outputs.C.cu_BTC_rel(2,:);
    end    
    
    
        % prepare max btc for plot limit
    max_btc = max([max(sim_btc_A),max(sim_btc_B),max(sim_btc_C)]);
    max_cu_btc = max([max(sim_cu_btc_A),max(sim_cu_btc_B),max(sim_cu_btc_C)]);
    
    
        % BTC
    h = figure(1);
    if outputs.a_particle_plot
        plot(outputs.time_vector_mins,sim_btc_A,'-o','markerSize',4,'markerFaceColor',colors(1,:),'markerEdgeColor',colors(1,:),'Color',colors(1,:));
        hold on;
    end
    if outputs.b_particle_plot
        plot(outputs.time_vector_mins,sim_btc_B,'-o','markerSize',4,'markerFaceColor',colors(2,:),'markerEdgeColor',colors(2,:),'Color',colors(2,:));
        hold on;
    end
    if outputs.c_particle_plot
        plot(outputs.time_vector_mins,sim_btc_C,'-o','markerSize',4,'markerFaceColor',colors(3,:),'markerEdgeColor',colors(3,:),'Color',colors(3,:));
    end
    hold off;
    title('Breakthrough curve showing mass (M) crossing measurement plane');
    xlabel('t [minutes]');
    ylabel('Normalized dM/dt');
    xlim([0 max(outputs.time_vector_mins)]);    
    if max_btc ~= 0
        ylim([0 max_btc*1.2]);
    end
    
    legend(btc_legend,'Location',leg_loc);
    set(gca,'FontSize',16);
    savefig(h,defs.last_output_btc_fig);
    saveas(gcf, defs.last_output_btc_jpg);
    close(h);
    
        % Cu BTC
    h = figure(2);
    if outputs.a_particle_plot
        plot(outputs.time_vector_mins,sim_cu_btc_A,'-o','markerSize',4,'markerFaceColor',colors(1,:),'markerEdgeColor',colors(1,:),'Color',colors(1,:));
        hold on;
    end
    if outputs.b_particle_plot
        plot(outputs.time_vector_mins,sim_cu_btc_B,'-o','markerSize',4,'markerFaceColor',colors(2,:),'markerEdgeColor',colors(2,:),'Color',colors(2,:));
        hold on;
    end
    if outputs.c_particle_plot
        plot(outputs.time_vector_mins,sim_cu_btc_C,'-o','markerSize',4,'markerFaceColor',colors(3,:),'markerEdgeColor',colors(3,:),'Color',colors(3,:));
    end
    hold off;
    title('Mass (M) downstream of measurement plane');
    xlabel('t [minutes]');
    ylabel('M / M0');
    xlim([0 max(outputs.time_vector_mins)]);    
    if max_cu_btc ~= 0
        ylim([0 max_cu_btc]);
    end

    legend(btc_legend,'Location',leg_loc);
    set(gca,'FontSize',16);
    savefig(h,defs.last_output_cu_btc_fig);
    saveas(gcf, defs.last_output_cu_btc_jpg);
    close(h);
    
        % BTC - semilog
    h = figure(3);
    if outputs.a_particle_plot
        semilogy(outputs.time_vector_mins,sim_btc_A,'-o','markerSize',4,'markerFaceColor',colors(1,:),'markerEdgeColor',colors(1,:),'Color',colors(1,:));
        hold on;
    end
    if outputs.b_particle_plot
        semilogy(outputs.time_vector_mins,sim_btc_B,'-o','markerSize',4,'markerFaceColor',colors(2,:),'markerEdgeColor',colors(2,:),'Color',colors(2,:));
        hold on;
    end
    if outputs.c_particle_plot
        semilogy(outputs.time_vector_mins,sim_btc_C,'-o','markerSize',4,'markerFaceColor',colors(3,:),'markerEdgeColor',colors(3,:),'Color',colors(3,:));
    end
    hold off;
    title('Breakthrough curve showing mass (M) crossing measurement plane - semilog');
    xlabel('t [minutes]');
    ylabel('Normalized dM/dt');
    xlim([0 max(outputs.time_vector_mins)]);
%     if max_btc ~= 0
%         ylim([0 max_btc*1.2]);
%     end

    legend(btc_legend,'Location',leg_loc);
    set(gca,'FontSize',16);
    savefig(h,defs.last_output_btc_semi_fig);
    saveas(gcf, defs.last_output_btc_semi_jpg);
    close(h);
    
        % Cu BTC - semilog
    h = figure(4);
    if outputs.a_particle_plot
        semilogy(outputs.time_vector_mins,1-sim_cu_btc_A,'-o','markerSize',4,'markerFaceColor',colors(1,:),'markerEdgeColor',colors(1,:),'Color',colors(1,:));
        hold on;
    end
    if outputs.b_particle_plot
        semilogy(outputs.time_vector_mins,1-sim_cu_btc_B,'-o','markerSize',4,'markerFaceColor',colors(2,:),'markerEdgeColor',colors(2,:),'Color',colors(2,:));
        hold on;
    end
    if outputs.c_particle_plot
        semilogy(outputs.time_vector_mins,1-sim_cu_btc_C,'-o','markerSize',4,'markerFaceColor',colors(3,:),'markerEdgeColor',colors(3,:),'Color',colors(3,:));
    end
    hold off;
    title('Mass (M) downstream of measurement plane - semilog');
    xlabel('t [minutes]');
    ylabel('M / M0');
    xlim([0 max(outputs.time_vector_mins)]);
%     if max_cu_btc ~= 0
%         ylim([0 max_cu_btc]);
%     end
    
    legend(btc_legend,'Location',leg_loc);
    set(gca,'FontSize',16);
    savefig(h,defs.last_output_cu_btc_semi_fig);
    saveas(gcf, defs.last_output_cu_btc_semi_jpg);
    close(h);
    
        % BTC - loglog
    h = figure(5);
    if outputs.a_particle_plot
        loglog(outputs.time_vector_mins,sim_btc_A,'-o','markerSize',4,'markerFaceColor',colors(1,:),'markerEdgeColor',colors(1,:),'Color',colors(1,:));
        hold on;
    end
    if outputs.b_particle_plot
        loglog(outputs.time_vector_mins,sim_btc_B,'-o','markerSize',4,'markerFaceColor',colors(2,:),'markerEdgeColor',colors(2,:),'Color',colors(2,:));
        hold on;
    end
    if outputs.c_particle_plot
        loglog(outputs.time_vector_mins,sim_btc_C,'-o','markerSize',4,'markerFaceColor',colors(3,:),'markerEdgeColor',colors(3,:),'Color',colors(3,:));
    end
    hold off;
    title('Breakthrough curve showing mass (M) crossing measurement plane - loglog');
    xlabel('t [minutes]');
    ylabel('Normalized dM/dt');
    xlim([0 max(outputs.time_vector_mins)]);
%     if max_btc ~= 0
%       ylim([0 max_btc*1.2]);
%     end

    legend(btc_legend,'Location',leg_loc);
    set(gca,'FontSize',16);
    savefig(h,defs.last_output_btc_loglog_fig);
    saveas(gcf, defs.last_output_btc_loglog_jpg);
    close(h);
    
        % Cu BTC - loglog
    h = figure(6);
    if outputs.a_particle_plot
        loglog(outputs.time_vector_mins,1-sim_btc_A,'-o','markerSize',4,'markerFaceColor',colors(1,:),'markerEdgeColor',colors(1,:),'Color',colors(1,:));
        hold on;
    end
    if outputs.b_particle_plot
        loglog(outputs.time_vector_mins,1-sim_btc_B,'-o','markerSize',4,'markerFaceColor',colors(2,:),'markerEdgeColor',colors(2,:),'Color',colors(2,:));
        hold on;
    end
    if outputs.c_particle_plot
        loglog(outputs.time_vector_mins,1-sim_btc_C,'-o','markerSize',4,'markerFaceColor',colors(3,:),'markerEdgeColor',colors(3,:),'Color',colors(3,:));
    end
    hold off;
    title('Mass (M) downstream of measurement plane - loglog');
    xlabel('t [minutes]');
    ylabel('M / M0');
    xlim([0 max(outputs.time_vector_mins)]);
%     if max_cu_btc ~= 0
%       ylim([0 max_cu_btc]);
%     end

    legend(btc_legend,'Location',leg_loc);
    set(gca,'FontSize',16);
    savefig(h,defs.last_output_cu_btc_loglog_fig);
    saveas(gcf, defs.last_output_cu_btc_loglog_jpg);
    close(h);
    
    
    
    %%%% RAW figs
    
    sim_btc_A = outputs.A.BTC_rel(2,:);
    sim_cu_btc_A = outputs.A.cu_BTC_rel(2,:);
    sim_btc_B = outputs.B.BTC_rel(2,:);
    sim_cu_btc_B = outputs.B.cu_BTC_rel(2,:);
    sim_btc_C = outputs.C.BTC_rel(2,:);
    sim_cu_btc_C = outputs.C.cu_BTC_rel(2,:);
    
        % prepare max btc for plot limit
    max_btc = max([max(sim_btc_A),max(sim_btc_B),max(sim_btc_C)]);
    max_cu_btc = max([max(sim_cu_btc_A),max(sim_cu_btc_B),max(sim_cu_btc_C)]);
    
    
        % BTC RAW
    h = figure(7);
    if outputs.a_particle_plot
        plot(outputs.time_vector_mins,sim_btc_A,'-o','markerSize',4,'markerFaceColor',colors(1,:),'markerEdgeColor',colors(1,:),'Color',colors(1,:));
        hold on;
    end
    if outputs.b_particle_plot
        plot(outputs.time_vector_mins,sim_btc_B,'-o','markerSize',4,'markerFaceColor',colors(2,:),'markerEdgeColor',colors(2,:),'Color',colors(2,:));
        hold on;
    end
    if outputs.c_particle_plot
        plot(outputs.time_vector_mins,sim_btc_C,'-o','markerSize',4,'markerFaceColor',colors(3,:),'markerEdgeColor',colors(3,:),'Color',colors(3,:));
    end
    hold off;
    title('Breakthrough curve showing mass (M) crossing measurement plane');
    xlabel('t [minutes]');
    ylabel('Normalized dM/dt');
    xlim([0 max(outputs.time_vector_mins)]);    
    if max_btc ~= 0
        ylim([0 max_btc*1.2]);
    end
    
    legend(btc_legend,'Location',leg_loc);
    set(gca,'FontSize',16);
    savefig(h,defs.last_output_raw_btc_fig);
    saveas(gcf, defs.last_output_raw_btc_jpg);
    close(h);
    
        % Cu BTC RAW
    h = figure(8);
    if outputs.a_particle_plot
        plot(outputs.time_vector_mins,sim_cu_btc_A,'-o','markerSize',4,'markerFaceColor',colors(1,:),'markerEdgeColor',colors(1,:),'Color',colors(1,:));
        hold on;
    end
    if outputs.b_particle_plot
        plot(outputs.time_vector_mins,sim_cu_btc_B,'-o','markerSize',4,'markerFaceColor',colors(2,:),'markerEdgeColor',colors(2,:),'Color',colors(2,:));
        hold on;
    end
    if outputs.c_particle_plot
        plot(outputs.time_vector_mins,sim_cu_btc_C,'-o','markerSize',4,'markerFaceColor',colors(3,:),'markerEdgeColor',colors(3,:),'Color',colors(3,:));
    end
    hold off;
    title('Mass (M) downstream of measurement plane');
    xlabel('t [minutes]');
    ylabel('M / M0');
    xlim([0 max(outputs.time_vector_mins)]);    
    if max_cu_btc ~= 0
        ylim([0 max_cu_btc]);
    end

    legend(btc_legend,'Location',leg_loc);
    set(gca,'FontSize',16);
    savefig(h,defs.last_output_raw_cu_btc_fig);
    saveas(gcf, defs.last_output_raw_cu_btc_jpg);
    close(h);

elseif defs.output_btc_type == 1    
    %% plotting experiment compare sim
    
        % prepare legend
    btc_legend = {'Simulation', 'Experiment'};
    
%     sim_btc = outputs.B.BTC_rel_smooth;
%     sim_cu_btc = outputs.B.cu_BTC_rel_smooth;    
    
    if defs.smooth_btc == 1
        sim_btc = outputs.B.BTC_rel_smooth;
        sim_cu_btc = outputs.B.cu_BTC_rel_smooth;
    else
        sim_btc = outputs.B.BTC_rel(2,:);
        sim_cu_btc = outputs.B.cu_BTC_rel(2,:);
    end
    
        % prepare max btc for plot limit
    max_btc = max([max(inputs.exp_btc),max(sim_btc)]);
    max_cu_btc = max([max(inputs.exp_cu_btc),max(sim_cu_btc)]);
    
    
        % BTC
    h = figure(1);
    plot(outputs.time_vector_mins,sim_btc,'-','markerSize',4,'markerFaceColor',colors(2,:),'markerEdgeColor',colors(2,:),'Color',colors(2,:));
    hold on;
    scatter(outputs.time_vector_mins,inputs.exp_btc_comp,4,'o','markerFaceColor',colors(4,:),'markerEdgeColor',colors(4,:));
%     plot(outputs.time_vector_mins,inputs.exp_btc,'o','markerSize',4,'markerFaceColor',colors(4,:),'markerEdgeColor',colors(4,:),'Color',colors(4,:));
    hold off;
    title('Breakthrough curve showing mass (M) crossing measurement plane');
    xlabel('t [minutes]');
    ylabel('Normalized dM/dt');
    xlim([0 max(outputs.time_vector_mins)]);
    
    if max_btc ~= 0
        ylim([0 max_btc*1.2]);
    end
    
    legend(btc_legend,'Location',leg_loc);
    set(gca,'FontSize',16);
    savefig(h,defs.last_output_btc_fig);
    saveas(gcf,defs.last_output_btc_jpg);
    close(h);

        % cu BTC
    h = figure(2);
    plot(outputs.time_vector_mins,sim_cu_btc,'-','markerSize',4,'markerFaceColor',colors(2,:),'markerEdgeColor',colors(2,:),'Color',colors(2,:));
    hold on;
    scatter(outputs.time_vector_mins,inputs.exp_cu_btc_comp,4,'o','markerFaceColor',colors(4,:),'markerEdgeColor',colors(4,:));
%     plot(outputs.time_vector_mins,inputs.exp_cu_btc,'o','markerSize',4,'markerFaceColor',colors(4,:),'markerEdgeColor',colors(4,:),'Color',colors(4,:));    
    hold off;
    title('Mass (M) downstream of measurement plane');
    xlabel('t [minutes]');
    ylabel('M / M0');
    xlim([0 max(outputs.time_vector_mins)]);
    
    if max_cu_btc ~= 0
        ylim([0 max_cu_btc]);
    end
    
    legend(btc_legend,'Location',leg_loc);
    set(gca,'FontSize',16);
    savefig(h,defs.last_output_cu_btc_fig);
    saveas(gcf,defs.last_output_cu_btc_jpg);
    close(h);
    
        % BTC - semilog
    h = figure(3);
    semilogy(outputs.time_vector_mins,sim_btc,'-','markerSize',4,'markerFaceColor',colors(2,:),'markerEdgeColor',colors(2,:),'Color',colors(2,:));
    hold on;
    scatter(outputs.time_vector_mins,inputs.exp_btc_comp,4,'o','markerFaceColor',colors(4,:),'markerEdgeColor',colors(4,:));
    hold off;
    title('Breakthrough curve showing mass (M) crossing measurement plane - semilog');
    xlabel('t [minutes]');
    ylabel('Normalized dM/dt');
    xlim([0 max(outputs.time_vector_mins)]);

%     if max_btc ~= 0
%       ylim([0 max_btc*1.2]);
%     end
    
    legend(btc_legend,'Location',leg_loc);
    set(gca,'FontSize',16);
    savefig(h,defs.last_output_btc_semi_fig);
    saveas(gcf,defs.last_output_btc_semi_jpg);
    close(h);

        % cu BTC - semilog
    h = figure(4);
    semilogy(outputs.time_vector_mins,1-sim_cu_btc,'-','markerSize',4,'markerFaceColor',colors(2,:),'markerEdgeColor',colors(2,:),'Color',colors(2,:));
    hold on;
    scatter(outputs.time_vector_mins,1-inputs.exp_cu_btc_comp,4,'o','markerFaceColor',colors(4,:),'markerEdgeColor',colors(4,:));
    hold off;
    title('Mass (M) downstream of measurement plane - semilog');
    xlabel('t [minutes]');
    ylabel('M / M0');
    xlim([0 max(outputs.time_vector_mins)]);

%     if max_cu_btc ~= 0
%       ylim([0 max_cu_btc]);
%     end
    
    legend(btc_legend,'Location',leg_loc);
    set(gca,'FontSize',16);
    savefig(h,defs.last_output_cu_btc_semi_fig);
    saveas(gcf,defs.last_output_cu_btc_semi_jpg);
    close(h);
    
        % BTC - loglog
    h = figure(5);
    loglog(outputs.time_vector_mins,sim_btc,'-','markerSize',4,'markerFaceColor',colors(2,:),'markerEdgeColor',colors(2,:),'Color',colors(2,:));
    hold on;
    scatter(outputs.time_vector_mins,inputs.exp_btc_comp,4,'o','markerFaceColor',colors(4,:),'markerEdgeColor',colors(4,:));
    hold off;
    title('Breakthrough curve showing mass (M) crossing measurement plane - loglog');
    xlabel('t [minutes]');
    ylabel('Normalized dM/dt');
%     xlim([0 max(outputs.time_vector_mins)]);

%     if max_btc ~= 0
%       ylim([0 max_btc*1.2]);
%     end

    legend(btc_legend,'Location',leg_loc);
    set(gca,'FontSize',16);
    savefig(h,defs.last_output_btc_loglog_fig);
    saveas(gcf,defs.last_output_btc_loglog_jpg);
    close(h);

        % cu BTC - loglog
    h = figure(6);
    loglog(outputs.time_vector_mins,1-sim_cu_btc,'-','markerSize',4,'markerFaceColor',colors(2,:),'markerEdgeColor',colors(2,:),'Color',colors(2,:));
    hold on;
    scatter(outputs.time_vector_mins,1-inputs.exp_cu_btc_comp,4,'o','markerFaceColor',colors(4,:),'markerEdgeColor',colors(4,:));
    hold off;
    title('Mass (M) downstream of measurement plane - loglog');
    xlabel('t [minutes]');
    ylabel('M / M0');
%     xlim([0 max(outputs.time_vector_mins)]);

%     if max_cu_btc ~= 0
%       ylim([0 max_cu_btc]);
%     end

    legend(btc_legend,'Location',leg_loc);
    set(gca,'FontSize',16);
    savefig(h,defs.last_output_cu_btc_loglog_fig);
    saveas(gcf,defs.last_output_cu_btc_loglog_jpg);
    close(h);
    
    
    
    %%%% RAW figs
    
    sim_btc = outputs.B.BTC_rel(2,:);
    sim_cu_btc = outputs.B.cu_BTC_rel(2,:);

    
        % prepare max btc for plot limit
    max_btc = max([max(inputs.exp_btc),max(sim_btc)]);
    max_cu_btc = max([max(inputs.exp_cu_btc),max(sim_cu_btc)]);
    
    
        % BTC RAW
    h = figure(7);
    scatter(outputs.time_vector_mins,sim_btc,4,'.','markerFaceColor',colors(2,:),'markerEdgeColor',colors(2,:));
    hold on;
    scatter(inputs.exp_time_min,inputs.exp_btc,4,'o','markerFaceColor',colors(4,:),'markerEdgeColor',colors(4,:));
    hold off;
    title('Breakthrough curve showing mass (M) crossing measurement plane');
    xlabel('t [minutes]');
    ylabel('Normalized dM/dt');
    xlim([0 max(inputs.exp_time_min)]);
    
    if max_btc ~= 0
        ylim([0 max_btc*1.2]);
    end
    
    legend(btc_legend,'Location',leg_loc);
    set(gca,'FontSize',16);
    savefig(h,defs.last_output_raw_btc_fig);
    close(h);

        % cu BTC
    h = figure(8);
    scatter(outputs.time_vector_mins,sim_cu_btc,4,'.','markerFaceColor',colors(2,:),'markerEdgeColor',colors(2,:));
    hold on;
    scatter(inputs.exp_cu_time_min,inputs.exp_cu_btc,4,'o','markerFaceColor',colors(4,:),'markerEdgeColor',colors(4,:));
    hold off;
    title('Mass (M) downstream of measurement plane');
    xlabel('t [minutes]');
    ylabel('M / M0');
    xlim([0 max(inputs.exp_cu_time_min)]);
    
    if max_cu_btc ~= 0
        ylim([0 max_cu_btc]);
    end
    
    legend(btc_legend,'Location',leg_loc);
    set(gca,'FontSize',16);
    savefig(h,defs.last_output_raw_cu_btc_fig);
    close(h);    
	
	
elseif defs.output_btc_type == 2
	%% plotting karst comparison
	
	
        % prepare legend
    btc_legend = {'Simulation', 'Data'};
	
		% volume BTC
	btc_vol = outputs.B.BTC(2,:)*outputs.vol_per_part;
    btc_vol_smooth = sgolayfilt(outputs.B.BTC(2,:)*outputs.vol_per_part,defs.sgol_order,defs.sgol_fl);
    
        % prepare max btc for plot limit
	max_btc = max([max(inputs.discharge),max(btc_vol)]);		
    max_btc_rel = max([max(inputs.norm_discharge),max(outputs.B.BTC_rel(2,:))]);
	
        % BTC - rel - raw
    h = figure(1);
    plot(outputs.time_vector_mins,outputs.B.BTC_rel(2,:),'.','markerSize',4,'markerFaceColor',colors(2,:),'markerEdgeColor',colors(2,:),'Color',colors(2,:));
    hold on;
    plot(outputs.time_vector_mins,inputs.norm_discharge,'-o','markerSize',4,'markerFaceColor',colors(4,:),'markerEdgeColor',colors(4,:),'Color',colors(4,:));
    hold off;
    title('Breakthrough curve showing mass (M) crossing measurement plane');
    xlabel('t [minutes]');
    ylabel('Normalized dM/dt');
    xlim([0 max(outputs.time_vector_mins)]);
    
    if max_btc_rel ~= 0
    ylim([0 max_btc_rel*1.2]);
    end
    
    legend(btc_legend,'Location',leg_loc);
    set(gca,'FontSize',16);
    savefig(h,defs.last_output_raw_btc_fig);
    saveas(gcf,defs.last_output_raw_btc_jpg);    
    close(h);
    
        % BTC - rel - smooth
    h = figure(2);
    plot(outputs.time_vector_mins,outputs.B.BTC_rel_smooth,'.','markerSize',4,'markerFaceColor',colors(2,:),'markerEdgeColor',colors(2,:),'Color',colors(2,:));
    hold on;
    plot(outputs.time_vector_mins,inputs.norm_discharge,'-o','markerSize',4,'markerFaceColor',colors(4,:),'markerEdgeColor',colors(4,:),'Color',colors(4,:));
    hold off;
    title('Breakthrough curve showing mass (M) crossing measurement plane');
    xlabel('t [minutes]');
    ylabel('Normalized dM/dt');
    xlim([0 max(outputs.time_vector_mins)]);
    
    if max_btc_rel ~= 0
    ylim([0 max_btc_rel*1.2]);
    end
    
    legend(btc_legend,'Location',leg_loc);
    set(gca,'FontSize',16);
    savefig(h,defs.last_output_btc_fig);
    saveas(gcf,defs.last_output_btc_jpg);
    close(h);    

        % BTC - volume - raw
    h = figure(3);
    plot(outputs.time_vector_mins,btc_vol,'-','markerSize',4,'markerFaceColor',colors(2,:),'markerEdgeColor',colors(2,:),'Color',colors(2,:));
    hold on;
    plot(outputs.time_vector_mins,inputs.discharge,'-o','markerSize',4,'markerFaceColor',colors(4,:),'markerEdgeColor',colors(4,:),'Color',colors(4,:));
    hold off;
    title('Breakthrough curve showing mass (M) crossing measurement plane');
    xlabel('t [minutes]');
    ylabel('V [Liter]');
    xlim([0 max(outputs.time_vector_mins)]);
    dim = [0.2 0.5 0.3 0.3];
    str = {['v = ',num2str(defs.v_psi),' D = ',num2str(defs.d_psi), ' beta = ',num2str(defs.beta),' tau = ',num2str(defs.tau)]};
    annotation('textbox',dim,'String',str,'FitBoxToText','on');
    if max_btc ~= 0
    ylim([0 max_btc*1.2]);
    end
    
    legend(btc_legend,'Location',leg_loc);
    set(gca,'FontSize',16);
    savefig(h,defs.last_output_raw_btc_vol_fig);
    saveas(gcf,defs.last_output_raw_btc_vol_jpg);
    close(h);
    
        % BTC - volume - smooth
    h = figure(4);
    plot(outputs.time_vector_mins,btc_vol_smooth,'o','markerSize',2,'markerFaceColor',colors(2,:),'markerEdgeColor',colors(2,:),'Color',colors(2,:));
    hold on;
    plot(outputs.time_vector_mins,inputs.discharge,'-o','markerSize',4,'markerFaceColor',colors(4,:),'markerEdgeColor',colors(4,:),'Color',colors(4,:));
    hold off;
    title('Breakthrough curve showing mass (M) crossing measurement plane');
    xlabel('t [minutes]');
    ylabel('V [Liter]');
    xlim([0 max(outputs.time_vector_mins)]);
    dim = [0.2 0.5 0.3 0.3];
    str = {['v = ',num2str(defs.v_psi),' D = ',num2str(defs.d_psi), ' beta = ',num2str(defs.beta),' tau = ',num2str(defs.tau)]};
    annotation('textbox',dim,'String',str,'FitBoxToText','on');
    if max_btc ~= 0
    ylim([0 max_btc*1.2]);
    end
    
    legend(btc_legend,'Location',leg_loc);
    set(gca,'FontSize',16);
    savefig(h,defs.last_output_btc_vol_fig);
    saveas(gcf,defs.last_output_btc_vol_jpg);    close(h);
end

if defs.sim_type == 2
    %% Plotting Extent of Reaction and Reaction Rate:
    
        % Extent of Reaction
    h = figure(1);
    plot(outputs.extent_of_reaction(1,:)./60,outputs.extent_of_reaction(2,:),'b-');
    title('Extent of Reaction');
    xlabel('Time, min');
    ylabel('Extent of Reaction, # of particles');
    
    legend('Extent of Reaction','Location',leg_loc);
    set(gca,'FontSize',16);
    savefig(h,defs.last_output_extent_of_reaction_fig);
    saveas(gcf,defs.last_output_extent_of_reaction_jpg);
    close(h);
    
        % Reaction Rate
    h = figure(2);
    plot(outputs.reaction_rate(1,:)./60,outputs.reaction_rate(2,:),'bo-');
    title('Reaction Rate');
    xlabel('Time, min');
    ylabel('Reaction Rate, # of particles per time step');
    
    legend('Reaction Rate','Location',leg_loc);
    set(gca,'FontSize',16);
    savefig(h,defs.last_reaction_rate_fig);
    saveas(gcf,defs.last_output_reaction_rate_jpg);
    close(h);

end


end
