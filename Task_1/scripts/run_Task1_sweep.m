%% Task 1: PV Array Load Line Characteristics Validation
model_name = 'Task1_PV_LoadLine_Validation';

% Open model quietly if not already open
if ~bdIsLoaded(model_name)
    open_system(model_name);
end

% Define resistance sweep range
R_range = [0.2:0.8:20, 22:4:60, 70:15:250]; 
N = length(R_range);

V_results = zeros(1, N);
I_results = zeros(1, N);

fprintf('Sweeping R_load across %d points...\n', N);

for k = 1:N
    assignin('base', 'R_load', R_range(k));
    sim(model_name);
    
    V_results(k) = V_pv(end);
    I_results(k) = I_pv(end);
end

P_results = V_results .* I_results;

% ==================== LOGGING ADDITION ====================
fprintf('\n================ PV LOAD LINE DATA LOG ================\n');
fprintf('%-12s | %-12s | %-12s | %-12s\n', 'R_load (Ohm)', 'Voltage (V)', 'Current (A)', 'Power (W)');
fprintf('-------------------------------------------------------\n');
R_log_targets = [2, 5, 9.8, 20, 50]; % Target loads to display
for R_target = R_log_targets
    [~, idx] = min(abs(R_range - R_target));
    fprintf('%-12.1f | %-12.2f | %-12.2f | %-12.2f\n', ...
        R_range(idx), V_results(idx), I_results(idx), P_results(idx));
end
fprintf('=======================================================\n\n');
% ==========================================================

%% Plotting I-V, P-V, and Load Line Overlay
R_sample = [2, 5, 9.8, 20, 50]; 
colors = ['g', 'm', 'k', 'c', 'r'];

fig = figure('Color', 'w', 'Position', [100, 100, 900, 600]);

% Subplot 1: I-V Curve and Load Lines
subplot(2,1,1);
plot(V_results, I_results, 'b-', 'LineWidth', 2.5, 'DisplayName', 'PV Array I-V Curve');
hold on; grid on;

V_line = linspace(0, max(V_results), 200);

for i = 1:length(R_sample)
    R_val = R_sample(i);
    I_line = V_line / R_val;
    
    plot(V_line, I_line, '--', 'Color', colors(i), 'LineWidth', 1.2, ...
        'DisplayName', sprintf('Load Line R = %.1f \\Omega', R_val));
    
    [~, idx] = min(abs(I_results - (V_results / R_val)));
    plot(V_results(idx), I_results(idx), 'o', 'MarkerFaceColor', colors(i), ...
        'MarkerEdgeColor', 'k', 'MarkerSize', 6, 'HandleVisibility', 'off');
end

ylim([0, max(I_results)+1]);
xlim([0, max(V_results)+2]);
title('Validation of PV Array Load Line Characteristics');
xlabel('Voltage (V)');
ylabel('Current (A)');
legend('Location', 'northeast');

% Subplot 2: P-V Curve and MPP Highlight
subplot(2,1,2);
plot(V_results, P_results, 'r-', 'LineWidth', 2, 'DisplayName', 'P-V Curve');
hold on; grid on;

[P_mpp, idx_mpp] = max(P_results);
plot(V_results(idx_mpp), P_mpp, 'kp', 'MarkerFaceColor', 'y', 'MarkerSize', 12, ...
    'DisplayName', sprintf('MPP (%.1fV, %.1fW)', V_results(idx_mpp), P_mpp));

title('PV Array Power Characteristic (P-V)');
xlabel('Voltage (V)');
ylabel('Power (W)');
legend('Location', 'northwest');

% Ensure report_figures directory exists and save plot
if ~exist('report_figures', 'dir')
    mkdir('report_figures');
end
saveas(fig, fullfile('report_figures', 'Task1_LoadLine_Plot.png'));