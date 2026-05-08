%% Part 1: Comparison of Time and Energy
clear; clc;

% Data points (Calculated from Hohmann vs. Purnell models)
labels = {'Hohmann Transfer', 'Rich Purnell Maneuver'};
times = [258.8, 210]; % Days
energy = [5.59, 12.0]; % km/s (Delta-V)

% Figure 1: Time Comparison
figure('Name', 'Travel Time Comparison', 'Color', 'w');
b1 = bar(times, 0.6, 'FaceColor', 'flat');
b1.CData(1,:) = [0.4 0.8 0.4]; % Green for Hohmann
b1.CData(2,:) = [0.8 0.4 0.4]; % Red for Purnell
set(gca, 'xticklabel', labels, 'FontSize', 12);
ylabel('Travel Time (Days)', 'FontSize', 14);
title('Travel Time to Mars: Speed Comparison', 'FontSize', 16);
grid on;
text(1, times(1)+5, [num2str(times(1)) ' Days'], 'HorizontalAlignment', 'center', 'FontSize', 12);
text(2, times(2)+5, [num2str(times(2)) ' Days'], 'HorizontalAlignment', 'center', 'FontSize', 12);

% Figure 2: Energy Comparison
figure('Name', 'Energy Cost Comparison', 'Color', 'w');
b2 = bar(energy, 0.6, 'FaceColor', 'flat');
b2.CData(1,:) = [0.4 0.8 0.4]; 
b2.CData(2,:) = [0.8 0.4 0.4];
set(gca, 'xticklabel', labels, 'FontSize', 12);
ylabel('Total Delta-V Requirement (km/s)', 'FontSize', 14);
title('Energy Cost: The "Fuel Price" of Speed', 'FontSize', 16);
grid on;
text(1, energy(1)+0.5, [num2str(energy(1)) ' km/s'], 'HorizontalAlignment', 'center', 'FontSize', 12);
text(2, energy(2)+0.5, [num2str(energy(2)) ' km/s'], 'HorizontalAlignment', 'center', 'FontSize', 12);