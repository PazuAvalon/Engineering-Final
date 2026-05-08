%% Part 2 Methodology: The "Too Fast" Failure Case
clear; clc;

% --- 1. Constants ---
mu_earth = 3.986e5;  
R_earth = 6371;      
perigee_alt = 500;   
rp = R_earth + perigee_alt; 

% --- 2. Case A: Actual Purnell Velocity (Success) ---
v_inf_success = 5.8; % km/s
a_s = -mu_earth / v_inf_success^2;
e_s = 1 - (rp / a_s);
theta_s = linspace(-acos(1/e_s)+0.1, acos(1/e_s)-0.1, 500);
r_s = a_s * (1 - e_s^2) ./ (1 + e_s * cos(theta_s));
x_s = r_s .* cos(theta_s); y_s = r_s .* sin(theta_s);

% --- 3. Case B: "Too Fast" (Failure) ---
v_inf_fast = 9.5; % Much higher velocity
a_f = -mu_earth / v_inf_fast^2;
e_f = 1 - (rp / a_f);
theta_f = linspace(-acos(1/e_f)+0.1, acos(1/e_f)-0.1, 500);
r_f = a_f * (1 - e_f^2) ./ (1 + e_f * cos(theta_f));
x_f = r_f .* cos(theta_f); y_f = r_f .* sin(theta_f);

% --- 4. Visualization ---
figure('Color', 'w', 'Position', [100, 100, 900, 700]);
hold on; axis equal; grid on;

% Earth
fill(R_earth*cos(linspace(0,2*pi,100)), R_earth*sin(linspace(0,2*pi,100)), [0.2 0.5 0.8], 'DisplayName', 'Earth');

% Success Path (Solid Red)
plot(x_s, y_s, 'r', 'LineWidth', 2.5, 'DisplayName', 'Actual Movement (Success)');

% Too Fast Path (Magenta Dash-Dot)
plot(x_f, y_f, 'm-.', 'LineWidth', 2, 'DisplayName', 'Too Fast (Failed Turn)');

% Undeflected Path (Blue Dotted)
line_len = 40000;
plot([-line_len, line_len], [rp, -rp], 'b:', 'LineWidth', 1.5, 'DisplayName', 'Straight Path (No Gravity)');

title('Methodology: Velocity Sensitivity & Turning Angle Failure');
xlabel('Distance (km)'); ylabel('Distance (km)');
legend('Location', 'northeastoutside');