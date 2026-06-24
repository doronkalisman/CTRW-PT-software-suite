function plot_particles(defs,outputs)

fig_prefix = defs.last_output_plot;
fig_suffix = '.fig';
jpg_suffix = '.jpg';

lett_list = ["a" "b" "c"];
particle_plots = [outputs.a_particle_plot outputs.b_particle_plot outputs.c_particle_plot];
output_particles = [outputs.sim_a outputs.sim_b outputs.sim_c];
outputs_dirs = {defs.A_coords_data_dir defs.B_coords_data_dir defs.C_coords_data_dir};

times = length(outputs.output_times);
colors = defs.colors;   % Prepare colors
fig_substract = 0;

 %%
if (defs.sim_dim == 2) && ( defs.plot_maps == 1 || defs.plot_maps == 3 )

    for n=1:3
    lett = lett_list(n);
    particle_plot = particle_plots(n);
    outputs_dir = outputs_dirs(n);
    output_particle = output_particles(n);
    
    if (particle_plot == 0)
        fig_substract = fig_substract+1;
        continue;
    end
        
    for i=1:times
        output_time = int2str(outputs.output_times(i));
        fig_number = (((n-1)*times)+i) - (fig_substract*times);
            
        particle_coords = load(strcat(char(outputs_dir),'sim_time_',output_time,'.mat'));
        particle_coords = struct2cell(particle_coords);
        particle_coords = particle_coords{1,1};
        
        
                 % Scatter plots, separate:                
        h = figure(fig_number);
        hold on;

        fig_name = char(strcat(fig_prefix,'_',lett,'_',output_time,fig_suffix));
        jpg_name = char(strcat(fig_prefix,'_',lett,'_',output_time,jpg_suffix));

        if (isempty(particle_coords) == 0)
            scatter(particle_coords(1,:),particle_coords(2,:),'sizedata',1,'markerFacecolor',colors(n,:),'markerEdgecolor',colors(n,:));
        else
            scatter([],[],'sizedata',1,'markerFacecolor',colors(n,:),'markerEdgecolor',colors(n,:));                
        end


        title (strcat('t=',int2str(outputs.output_times(i))));
        set(gca, 'XAxisLocation','top');
        set(gca, 'YDir','reverse');
        axis equal;
        xlim ([0 defs.system_length]);
        ylim ([0 defs.system_width]);
        xlabel('[mm]');
        ylabel('[mm]');

        savefig(h, fig_name);
        saveas(gcf, jpg_name);
        hold off;
        close(h);
            
        
            % Histograms, separate:
        if (isempty(particle_coords) == 0)
            h = figure(fig_number);
            fig_name = char(strcat(fig_prefix,'_',lett,'_',output_time,'_conc',fig_suffix));
            jpg_name = char(strcat(fig_prefix,'_',lett,'_',output_time,'_conc',jpg_suffix));
            hold on;
            if defs.sim_dim == 1
                histogram(particle_coords(1,:),defs.system_binSize);
            else               
                part_hist = histcounts2(particle_coords(1,:),particle_coords(2,:),[defs.system_length defs.system_width],'XBinLimits',[0 defs.system_length],'YBinLimits',[0 defs.system_width]);
                part_hist = part_hist';
                
                    % normalize when comparing to experiment to achieve same resultion
                if output_particle.max_particle_in_mm_cell > 0 && defs.output_btc_type == 1 
                    part_hist = part_hist/output_particle.max_particle_in_mm_cell;
                end
                
                s = surface(part_hist);
                s.EdgeColor = 'none';
                set(gca, 'XAxisLocation','top');
                set(gca, 'YDir','reverse');
                axis equal;
                xlim ([0 defs.system_length]);
                ylim ([0 defs.system_width]);
                
                ylabel('[mm]');
            end
            c = colorbar;
            caxis([0 1]);
            c.Label.String = 'C/C0';
            c.Label.FontWeight = 'bold';
            c.Label.FontSize = 12;
            title (strcat('t=',int2str(outputs.output_times(i))));
            xlabel('[mm]');
            savefig(h, fig_name);
            saveas(gcf, jpg_name);
            hold off;
            close(h);
        end
    end
    end
end

%% Scatter plots, combined:

if (defs.sim_dim == 2) && ( defs.plot_maps == 2 || defs.plot_maps == 3 )

    for i=1:times
        output_time = int2str(outputs.output_times(i));
        fig_number = i;

        for n=1:3

            outputs_dir = outputs_dirs(n);    
            particle_coords = load(strcat(char(outputs_dir),'sim_time_',output_time,'.mat'));
            particle_coords = struct2cell(particle_coords);
            particle_coords = particle_coords{1,1};

            h = figure(fig_number);
            hold on;

            if (isempty(particle_coords) == 0)
                scatter(particle_coords(1,:),particle_coords(2,:),'sizedata',1,'markerFacecolor',colors(n,:),'markerEdgecolor',colors(n,:));
            else
                scatter([],[],'sizedata',1,'markerFacecolor',colors(n,:),'markerEdgecolor',colors(n,:));                
            end

        end

        fig_name = char(strcat(fig_prefix,'_combined_',output_time,fig_suffix));
        jpg_name = char(strcat(fig_prefix,'_combined_',output_time,jpg_suffix));
        title (strcat('t=',int2str(outputs.output_times(i))));
        set(gca, 'XAxisLocation','top');
        set(gca, 'YDir','reverse');
        axis equal;
        xlim ([0 defs.system_length]);
        ylim ([0 defs.system_width]);
        xlabel('[mm]');
        ylabel('[mm]');

        savefig(h, fig_name);
        saveas(gcf, jpg_name);
        hold off;
        close(h);

    end

end

%% 1D 
if (defs.sim_dim == 1) && ( defs.plot_maps == 1 || defs.plot_maps == 3 )

    for n=1:3
        lett = lett_list(n);
        particle_plot = particle_plots(n);
        outputs_dir = outputs_dirs(n);
        output_particle = output_particles(n);

        if (particle_plot == 0)
            fig_substract = fig_substract+1;
            continue;
        end

        for i=1:times
            output_time = int2str(outputs.output_times(i));
            fig_number = (((n-1)*times)+i) - (fig_substract*times);

            particle_coords = load(strcat(char(outputs_dir),'sim_time_',output_time,'.mat'));
            particle_coords = struct2cell(particle_coords);
            particle_coords = particle_coords{1,1};

                     % Scatter plots, separate:


                % Histograms, separate:
            if (isempty(particle_coords) == 0)
                h = figure(fig_number);
                fig_name = char(strcat(fig_prefix,'_',lett,'_',output_time,'_conc',fig_suffix));
                jpg_name = char(strcat(fig_prefix,'_',lett,'_',output_time,'_conc',jpg_suffix));
                hold on;

                histogram(particle_coords(1,:),defs.system_binNumber);

                title (strcat('t=',int2str(outputs.output_times(i))));
                xlabel('[mm]');
                xlim ([0 defs.system_length]);
                
                savefig(h, fig_name);
                saveas(gcf, jpg_name);
                hold off;
                close(h);
            end
        end
    end
end

end