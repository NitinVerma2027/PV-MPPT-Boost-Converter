t     = out.tout;
V_pv  = out.Vpv;
P_pv  = V_pv .* out.Ipv;
P_mpp = 305.20; % SunPower SPR-305E Theoretical Max Power

% Indices for steady-state evaluation windows
i_ss1 = find(t >= 1.0 & t <= 1.4);
i_ss2 = find(t >= 1.8 & t <= 2.0);

P_avg_before = mean(P_pv(i_ss1));
P_avg_after  = mean(P_pv(i_ss2));

eff_before = (P_avg_before / P_mpp) * 100;
eff_after  = (P_avg_after  / P_mpp) * 100;

fprintf('================ MPPT PERFORMANCE REPORT ================\n');
fprintf('Theoretical MPP Peak Power : %.2f W\n\n', P_mpp);
fprintf('State 1 (50 Ohm Load | t = 1.0s to 1.4s):\n');
fprintf('  Average PV Power   : %.2f W\n', P_avg_before);
fprintf('  Tracking Efficiency: %.2f%%\n\n', eff_before);
fprintf('State 2 (25 Ohm Load | t = 1.8s to 2.0s):\n');
fprintf('  Average PV Power   : %.2f W\n', P_avg_after);
fprintf('  Tracking Efficiency: %.2f%%\n', eff_after);
fprintf('========================================================\n');