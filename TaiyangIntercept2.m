%% Part 3: Taiyang Shen - Relative Distance Only (Final Fix)
clear; clc;

t_intercept = 145;      
t = linspace(0, 180, 1000); 


v_rel_0 = 5.8;          % Initial speed gap (km/s)
a_nominal = 0.040;      % Success acceleration (km/s^2)
a_heavy = 0.034;        % Too heavy (sluggish)
a_light = 0.048;        % Too light (aggressive)

% Calculate the exact starting gap (km) to force a 0-hit at t_intercept
% Equation: gap = v_rel_0*t + 0.5*a*t^2
initial_gap = (v_rel_0 * t_intercept) - (0.5 * a_nominal * t_intercept); 
% Note: Using simplified linear closure for visual clarity
initial_gap = 420.5; 

% --- 3. Distance Calculations ---
% dist = -Initial_Gap + (Closing_Speed * t) + (0.5 * accel * t.^2)
dist_nominal = -initial_gap + (v_rel_0 * t) - (0.5 * a_nominal * t.^2);
dist_heavy   = -initial_gap + (v_rel_0 * t) - (0.5 * a_heavy * t.^2);
dist_light   = -initial_gap + (v_rel_0 * t) - (0.5 * a_light * t.^2);

% --- 4. Visualization ---
figure('Color', 'w', 'Position', [100, 100, 800, 500]);
hold on; grid on;

% Plotting the lines
plot(t, dist_nominal, 'g-', 'LineWidth', 3, 'DisplayName', 'Nominal Mission (SUCCESS)');
plot(t, dist_heavy, 'm--', 'LineWidth', 2, 'DisplayName', 'Too Heavy (FAILURE - Undershoot)');
plot(t, dist_light, 'c--', 'LineWidth', 2, 'DisplayName', 'Too Light (FAILURE - Overshoot)');

% The Target (Hermes)
yline(0, 'r-', 'LineWidth', 2.5, 'DisplayName', 'Hermes Position (Target)');

% The Contact Point Marker
plot(t_intercept, 0, 'ko', 'MarkerSize', 12, 'MarkerFaceColor', 'y', 'DisplayName', 'POINT OF CONTACT');

% Formatting
title('Methodology Part 3: Relative Distance to Intercept', 'FontSize', 14);
xlabel('Time from Ignition (seconds)', 'FontSize', 12);
ylabel('Distance to Target (km)', 'FontSize', 12);
legend('Location', 'southeast');

% Set limits to focus on the meeting point
ylim([-500, 100]); 
xlim([0, 180]);

% Annotations
text(t_intercept + 5, 20, 'Successful Docking', 'Color', 'g', 'FontWeight', 'bold');
text(10, -450, 'Starting 420km Behind', 'FontSize', 10);