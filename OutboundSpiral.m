clear; clc;

% --- 1. Constants & Initial Conditions ---
mu = 1.327124e11;   
AU = 1.495978e8;    
accel = 3.0e-7;     % Constant thrust
r0 = 1.0 * AU;      
v_earth = sqrt(mu / r0); 
y0 = [r0; 0; 0; v_earth]; 

% --- 2. Numerical Integration ---
tspan = [0, 400 * 24 * 3600]; 
options = odeset('RelTol', 1e-8);
[t, y] = ode45(@(t, y) spiral_equations(t, y, mu, accel), tspan, y0, options);

% --- 3. Extract Data ---
v_mag = sqrt(y(:,3).^2 + y(:,4).^2);
x = y(:,1) .* cos(y(:,2));
y_pos = y(:,1) .* sin(y(:,2));

% --- 4. Increment Logic (50 m/s) ---
v_increment = 0.05; 
marker_idx = [1]; 
last_v = v_mag(1);

for i = 2:length(v_mag)
    if v_mag(i) >= last_v + v_increment
        marker_idx = [marker_idx, i];
        last_v = v_mag(i);
    end
end

% --- 5. Visualization ---
figure('Color', 'w', 'Position', [100, 100, 850, 850]);
hold on; axis equal; grid on;

% Planetary Reference
th_ref = linspace(0, 2*pi, 500);
plot(AU*cos(th_ref), AU*sin(th_ref), 'k--', 'LineWidth', 0.5, 'HandleVisibility', 'off'); 
plot(1.524*AU*cos(th_ref), 1.524*AU*sin(th_ref), 'k--', 'LineWidth', 0.5, 'HandleVisibility', 'off'); 

% The Spiral Path
plot(x, y_pos, 'r-', 'LineWidth', 1.2, 'Color', [0.8 0 0 0.5], 'DisplayName', 'Hermes Trajectory');

% The Markers (Size 10)
plot(x(marker_idx), y_pos(marker_idx), 'b.', 'MarkerSize', 10, 'DisplayName', 'Velocity +50 m/s');

% Sun
plot(0, 0, 'yo', 'MarkerSize', 14, 'MarkerFaceColor', 'y', 'DisplayName', 'Sun');

title('Methodology: Incremental Acceleration Profile', 'FontSize', 14);
xlabel('Distance (km)'); ylabel('Distance (km)');
legend('Location', 'northeastoutside');

function dydt = spiral_equations(~, y, mu, a)
    r = y(1); vr = y(3); vth = y(4);
    dydt = [vr; vth/r; (vth^2/r) - (mu/r^2); -(vr*vth/r) + a];
end