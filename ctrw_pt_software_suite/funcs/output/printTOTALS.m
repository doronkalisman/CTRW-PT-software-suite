function printTOTALS(defs,sim,inputs,outputs)

colors = defs.colors;   % Prepare colors
leg_loc = 'southwest';


	% prepare legend
total_legend = {};
if outputs.a_particle_plot
	total_legend = [total_legend,'A particles'];
end
if outputs.b_particle_plot
	total_legend = [total_legend,'B particles'];
end
if outputs.c_particle_plot
	total_legend = [total_legend,'C particles'];
end

	% prepare max btc for plot limit
max_total = max([max(outputs.A.TOTAL_AT_t_rel(2,:)),max(outputs.B.TOTAL_AT_t_rel(2,:)),max(outputs.C.TOTAL_AT_t_rel(2,:))]);
max_dn = max([max(outputs.A.DN_AT_t_rel(2,:)),max(outputs.B.DN_AT_t_rel(2,:)),max(outputs.C.DN_AT_t_rel(2,:))]);


	% total
h = figure(1);
if outputs.a_particle_plot
	plot(outputs.time_vector_mins,outputs.A.TOTAL_AT_t_rel(2,:),'-o','markerSize',4,'markerFaceColor',colors(1,:),'markerEdgeColor',colors(1,:),'Color',colors(1,:));
	hold on;
end
if outputs.b_particle_plot
	plot(outputs.time_vector_mins,outputs.B.TOTAL_AT_t_rel(2,:),'-o','markerSize',4,'markerFaceColor',colors(2,:),'markerEdgeColor',colors(2,:),'Color',colors(2,:));
	hold on;
end
if outputs.c_particle_plot
	plot(outputs.time_vector_mins,outputs.C.TOTAL_AT_t_rel(2,:),'-o','markerSize',4,'markerFaceColor',colors(3,:),'markerEdgeColor',colors(3,:),'Color',colors(3,:));
end
hold off;
title('Total particles');
xlabel('t [minutes]');
ylabel('M / M0');
xlim([0 max(outputs.time_vector_mins)]);
ylim([0 max_total*1.2]);
legend(total_legend,'Location',leg_loc);
set(gca,'FontSize',16);
savefig(h,defs.last_output_total_fig);
saveas(gcf, defs.last_output_total_jpg);
close(h);

	% DN
h = figure(2);
if outputs.a_particle_plot
	plot(outputs.time_vector_mins,outputs.A.DN_AT_t_rel(2,:),'-o','markerSize',4,'markerFaceColor',colors(1,:),'markerEdgeColor',colors(1,:),'Color',colors(1,:));
	hold on;
end
if outputs.b_particle_plot
	plot(outputs.time_vector_mins,outputs.B.DN_AT_t_rel(2,:),'-o','markerSize',4,'markerFaceColor',colors(2,:),'markerEdgeColor',colors(1,:),'Color',colors(2,:));
	hold on;
end
if outputs.c_particle_plot
	plot(outputs.time_vector_mins,outputs.C.DN_AT_t_rel(2,:),'-o','markerSize',4,'markerFaceColor',colors(3,:),'markerEdgeColor',colors(3,:),'Color',colors(3,:));
end
hold off;
title('Particle rate');
xlabel('t [minutes]');
ylabel('M / M0');
xlim([0 max(outputs.time_vector_mins)]);
ylim([0 max_dn]);
legend(total_legend,'Location',leg_loc);
set(gca,'FontSize',16);
savefig(h,defs.last_output_dn_fig);
saveas(gcf, defs.last_output_dn_jpg);
close(h);


end
