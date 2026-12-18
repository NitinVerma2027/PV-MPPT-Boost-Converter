% Extract variables from workspace output
t    = out.tout;
V_pv = out.Vpv;
P_pv = V_pv .* out.Ipv;
D    = squeeze(out.D);

% Align Duty Cycle array dimensions if necessary
if length(D) ~= length(t)
    t_D = linspace(t(1), t(end), length(D));
    D   = interp1(t_D, D, t, 'previous', 'extrap');
end

% Create 3-Panel Figure
figure('Name', 'MPPT Transient Comparison', 'Color', 'w');

subplot(3,1,1);
plot(t, P_pv, 'r', 'LineWidth', 1.5); grid on;
title('PV Power Output'); ylabel('Power (W)');

subplot(3,1,2);
plot(t, V_pv, 'b', 'LineWidth', 1.5); grid on;
title('PV Voltage'); ylabel('Voltage (V)');

subplot(3,1,3);
plot(t, D, 'm', 'LineWidth', 1.5); grid on;
title('MPPT Duty Cycle Response'); xlabel('Time (s)'); ylabel('Duty Cycle');
ylim([0 1]);