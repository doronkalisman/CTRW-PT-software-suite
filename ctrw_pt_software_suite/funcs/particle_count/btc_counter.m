function [outputs,sim] = btc_counter(defs,sim,outputs)

%% importing parameters
a_last_cross = sim.A_particle.total_cross;
b_last_cross = sim.B_particle.total_cross;
c_last_cross = sim.C_particle.total_cross;

a_last_removed = sim.A_particle.total_removed;
b_last_removed = sim.B_particle.total_removed;
c_last_removed = sim.C_particle.total_removed;


%% calculating BTC
a_total_cross = 0;
b_total_cross = 0;
c_total_cross = 0;
% calculates the number of particles that are over the BTC for this
% iteration
if (isempty(sim.A_particle.coords) == 0)
    a_total_cross = sum((sim.A_particle.coords(1,:) > defs.btc_location));
end
if (isempty(sim.B_particle.coords) == 0)
    b_total_cross = sum((sim.B_particle.coords(1,:) > defs.btc_location));
end    
if (isempty(sim.C_particle.coords) == 0)
    c_total_cross = sum((sim.C_particle.coords(1,:) > defs.btc_location));
end


% calculates the total number of particles that left the simulation
a_total_removed = defs.a_particle.initial_num + sim.A_particle.total_injected_num + sim.A_particle.total_produced - length(sim.A_particle.coords) - sim.A_particle.total_reacted;
b_total_removed = defs.b_particle.initial_num + sim.B_particle.total_injected_num + sim.B_particle.total_produced - length(sim.B_particle.coords) - sim.B_particle.total_reacted;
c_total_removed = defs.c_particle.initial_num + sim.C_particle.total_injected_num + sim.C_particle.total_produced - length(sim.C_particle.coords) - sim.C_particle.total_reacted;


a_new_removed = 0;
b_new_removed = 0;
c_new_removed = 0;
% calculates the number of particles that left the simulation in this
% iteration
a_new_removed = a_total_removed - a_last_removed;
b_new_removed = b_total_removed - b_last_removed;
c_new_removed = c_total_removed - c_last_removed;


% calculates the number of particles that crossed the btc in this iteration
a_new_cross = max(a_total_cross + a_new_removed - a_last_cross,0);
b_new_cross = max(b_total_cross + b_new_removed - b_last_cross,0);
c_new_cross = max(c_total_cross + c_new_removed - c_last_cross,0);


%% outputs
A_BTC_dt = [sim.sim_time;a_new_cross];
outputs.A.BTC = [outputs.A.BTC,A_BTC_dt];
B_BTC_dt = [sim.sim_time;b_new_cross];
outputs.B.BTC = [outputs.B.BTC,B_BTC_dt];
C_BTC_dt = [sim.sim_time;c_new_cross];
outputs.C.BTC = [outputs.C.BTC,C_BTC_dt];

A_BTC_rel_dt = [sim.sim_time;a_new_cross/defs.a_particle.total_num];
outputs.A.BTC_rel = [outputs.A.BTC_rel,A_BTC_rel_dt];
B_BTC_rel_dt = [sim.sim_time;b_new_cross/defs.b_particle.total_num];
outputs.B.BTC_rel = [outputs.B.BTC_rel,B_BTC_rel_dt];
C_BTC_rel_dt = [sim.sim_time;c_new_cross/defs.c_particle.total_num];
outputs.C.BTC_rel = [outputs.C.BTC_rel,C_BTC_rel_dt];

A_cu_BTC_dt = [sim.sim_time;a_total_cross+a_total_removed];
outputs.A.cu_BTC = [outputs.A.cu_BTC,A_cu_BTC_dt];
B_cu_BTC_dt = [sim.sim_time;b_total_cross+b_total_removed];
outputs.B.cu_BTC = [outputs.B.cu_BTC,B_cu_BTC_dt];
C_cu_BTC_dt = [sim.sim_time;c_total_cross+c_total_removed];
outputs.C.cu_BTC = [outputs.C.cu_BTC,C_cu_BTC_dt];

A_cu_BTC_rel_dt = [sim.sim_time;(a_total_cross+a_total_removed)/defs.a_particle.total_num];
outputs.A.cu_BTC_rel = [outputs.A.cu_BTC_rel,A_cu_BTC_rel_dt];
B_cu_BTC_rel_dt = [sim.sim_time;(b_total_cross+b_total_removed)/defs.b_particle.total_num];
outputs.B.cu_BTC_rel = [outputs.B.cu_BTC_rel,B_cu_BTC_rel_dt];
C_cu_BTC_rel_dt = [sim.sim_time;(c_total_cross+c_total_removed)/defs.c_particle.total_num];
outputs.C.cu_BTC_rel = [outputs.C.cu_BTC_rel,C_cu_BTC_rel_dt];


A.TOTAL_AT_t_dt = [sim.sim_time;length(sim.A_particle.coords) + a_new_removed];
outputs.A.TOTAL_AT_t = [outputs.A.TOTAL_AT_t,A.TOTAL_AT_t_dt];
B.TOTAL_AT_t_dt = [sim.sim_time;length(sim.B_particle.coords) + b_new_removed];
outputs.B.TOTAL_AT_t = [outputs.B.TOTAL_AT_t,B.TOTAL_AT_t_dt];
C.TOTAL_AT_t_dt = [sim.sim_time;length(sim.C_particle.coords) + c_new_removed];
outputs.C.TOTAL_AT_t = [outputs.C.TOTAL_AT_t,C.TOTAL_AT_t_dt];


%% exporting parameters
sim.A_particle.total_cross = a_total_cross;
sim.B_particle.total_cross = b_total_cross;
sim.C_particle.total_cross = c_total_cross;

sim.A_particle.total_removed = a_total_removed;
sim.B_particle.total_removed = b_total_removed;
sim.C_particle.total_removed = c_total_removed;






end