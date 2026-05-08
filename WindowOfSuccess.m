%% Part 4: Maneuver Reliability - Risk Sensitivity Heatmap
clear; clc;

% --- 1. Define Error Ranges ---
% Mass Error: -10% to +10% (How much the ship's weight varied)
% Timing Error: -5 to +5 seconds (How much the pilot/computer missed the window)
mass_err_pct = linspace(-10, 10, 100); 
time_err_sec = linspace(-5, 5, 100);

[M_pct, T_sec] = meshgrid(mass_err_pct, time_err_sec);

% --- 2. Calculate Miss Distance (Physics-Based Penalty) ---
% Penalty 1: Mass error causes acceleration drift (approx 5km per 1% error)
% Penalty 2: Timing error causes position drift (approx 13.5km per second)
miss_km = sqrt((M_pct * 5.2).^2 + (T_sec * 13.5).^2);

% --- 3. Visualization ---
figure('Color', 'w', 'Position', [100, 100, 800, 650]);

% Create the heatmap
h = pcolor(M_pct, T_sec, miss_km);
set(h, 'EdgeColor', 'none', 'FaceColor', 'interp');

% Use a "Thermal" colormap (Dark = Safe, Yellow/White = Dangerous)
colormap(hot); 
c = colorbar;
ylabel(c, 'Miss Distance (km)', 'FontSize', 12);
caxis([0 100]); % Cap the color at 100km for visual contrast

hold on;

% Add a "Success Contour" 
% We define success as missing by less than 0.5km (Docking range)
contour(M_pct, T_sec, miss_km, [0.5 0.5], 'c', 'LineWidth', 2);

% --- 4. Formatting ---
title('Part 4: Intercept Sensitivity & Success Probability', 'FontSize', 14);
xlabel('Booster Mass Error (%)', 'FontSize', 12);
ylabel('Launch Timing Error (seconds)', 'FontSize', 12);

% Annotate the "Sweet Spot"
plot(0, 0, 'go', 'MarkerSize', 15, 'LineWidth', 2);
text(0.5, 0.5, 'TARGET DOCKING', 'Color', 'w', 'FontWeight', 'bold');

grid on;
set(gca, 'Layer', 'top'); % Keep grid lines visible