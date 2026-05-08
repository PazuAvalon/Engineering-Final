%% Orbit Visualization: Hohmann (Blue) vs. Purnell (Red)
figure('Name', 'Trajectory Comparison: The Martian', 'Color', 'w');
hold on; axis equal; grid on;

% 1. Planetary Orbits (Reference Lines)
theta = linspace(0, 2*pi, 500);
r_earth = 1.0;  % AU
r_mars = 1.524; % AU

plot(r_earth*cos(theta), r_earth*sin(theta), 'k--', 'LineWidth', 0.5); % Earth path
plot(r_mars*cos(theta), r_mars*sin(theta), 'k--', 'LineWidth', 0.5);  % Mars path

% 2. The Celestial Bodies (Points)
% Sun at Center
plot(0, 0, 'yo', 'MarkerSize', 18, 'MarkerFaceColor', 'y', 'DisplayName', 'The Sun'); 
% Earth (Standard Position)
plot(r_earth, 0, 'bo', 'MarkerSize', 10, 'MarkerFaceColor', 'b', 'DisplayName', 'Earth');
% Mars (Positioned for Intercept)
mars_angle = 2.4; % Radians
plot(r_mars*cos(mars_angle), r_mars*sin(mars_angle), 'ro', 'MarkerSize', 10, 'MarkerFaceColor', 'r', 'DisplayName', 'Mars');

% 3. The Hohmann Transfer (The Blue Line)
% Semi-major axis (a) is the average of Earth and Mars radii
a_hoh = (r_earth + r_mars) / 2;
e_hoh = (r_mars - r_earth) / (r_mars + r_earth);
t_hoh = linspace(0, pi, 100); % Half an orbit
r_hoh = a_hoh * (1 - e_hoh^2) ./ (1 + e_hoh * cos(t_hoh));
plot(r_hoh.*cos(t_hoh), r_hoh.*sin(t_hoh), 'b', 'LineWidth', 3, 'DisplayName', 'Hohmann Transfer');

% 4. The Purnell Maneuver (The Red Line)
% A high-energy ellipse that goes "outside" Mars' orbit and returns 
t_pur = linspace(0, 2.4, 100); 
a_pur = 1.35; % Higher semi-major axis for speed
e_pur = 0.28; 
r_pur = a_pur * (1 - e_pur^2) ./ (1 + e_pur * cos(t_pur));
plot(r_pur.*cos(t_pur), r_pur.*sin(t_pur), 'r', 'LineWidth', 3, 'DisplayName', 'Purnell Maneuver');

% 5. Labeling and Aesthetics
title('Orbital Intercept Comparison', 'FontSize', 16);
xlabel('Distance (AU)', 'FontSize', 12);
ylabel('Distance (AU)', 'FontSize', 12);
legend('Location', 'northeastoutside');

% Add a text annotation for the Earth Flyby point
text(1.1, 0.1, 'Earth Flyby & Resupply', 'FontSize', 10, 'FontWeight', 'bold');