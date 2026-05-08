%% Part 3: The Intercept (Hitting Zero)
clear; clc;

% --- Parameters ---
initial_gap = 500;      % km
v_hermes = 13.5;        % km/s
v_booster_0 = 7.7;      % km/s
accel_hermes = 0.0005;  % km/s^2
accel_booster = 0.08;   % km/s^2

% Solve for the exact time they meet (Quadratic Formula)
% Relative Accel (Ar) = Ab - Ah
% Relative Vel (Vr) = Vb - Vh
Ar = accel_booster - accel_hermes;
Vr = v_booster_0 - v_hermes;
% Equation: 0.5*Ar*t^2 + Vr*t - initial_gap = 0
t_meet = (-Vr + sqrt(Vr^2 - 4*(0.5*Ar)*(-initial_gap))) / (2*0.5*Ar);

% Time vector from start to exactly the meeting point
t = linspace(0, t_meet, 1000); 

% Relative Position
pos_rel = -initial_gap + (v_booster_0 - v_hermes)*t + 0.5*(accel_booster - accel_hermes)*t.^2;

% Plotting
figure('Color', 'w');
plot(t, pos_rel, 'b', 'LineWidth', 2.5);
hold on; grid on;
yline(0, 'r--', 'LineWidth', 2); % The "Target" Line
plot(t_meet, 0, 'go', 'MarkerSize', 12, 'MarkerFaceColor', 'g');

title('Relative Distance: Closing to Zero');
xlabel('Seconds since launch');
ylabel('Distance to Hermes (km)');
legend('Taiyang Shen Path', 'Hermes Position (0)', 'Contact!');