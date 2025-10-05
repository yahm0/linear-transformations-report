%% The Art of Linear Transformations - Figure Generation Script
% MAS 3105 Computational Linear Algebra
% Author: Adam M. Nuccio
% Date: Fall 2025
%
% This script generates all 8 figures for the technical report.
% Figures are automatically saved to ../figures/ directory.

%% Setup
clear; clc; close all;

% Ensure figures directory exists
if ~exist('../figures', 'dir')
    mkdir('../figures');
end

fprintf('==========================================================\n');
fprintf('  The Art of Linear Transformations - Figure Generator\n');
fprintf('  MAS 3105 - Fall 2025\n');
fprintf('==========================================================\n\n');

%% Define Unit Square
% The unit square has vertices at (0,0), (0,1), (1,1), (1,0)
% First row = x1 coordinates, second row = x2 coordinates
B = [0, 0, 1, 1;
     0, 1, 1, 0];

%% Figure 1: Rotation by theta = pi/6 (30 degrees)
fprintf('[1/8] Generating rotation_pi6.png...\n');

theta = pi/6;
A = [cos(theta), -sin(theta);
     sin(theta),  cos(theta)];

figure('Position', [100, 100, 600, 600]);
clf;
patch(B(1,:), B(2,:), 'c', 'EdgeColor', 'k')
hold on
axis([-1.5, 1.5, -1.5, 1.5])
axis square
grid on
xlabel('x_1', 'FontSize', 12)
ylabel('x_2', 'FontSize', 12)
title('Rotation by \theta = \pi/6 (30 degrees)', 'FontSize', 14)

colors = ['y', 'r', 'g', 'b', 'm', 'k', 'c', 'y', 'r', 'g', 'b', 'm'];
for k = 1:12
    C = A^k * B;
    patch(C(1,:), C(2,:), colors(k), 'EdgeColor', 'k')
end
hold off
saveas(gcf, '../figures/rotation_pi6.png');
fprintf('    ✓ Saved: 12-petaled mandala pattern\n\n');

%% Figure 2: Rotation by theta = pi/4 (45 degrees)
fprintf('[2/8] Generating rotation_pi4.png...\n');

theta = pi/4;
A = [cos(theta), -sin(theta);
     sin(theta),  cos(theta)];

figure('Position', [100, 100, 600, 600]);
clf;
patch(B(1,:), B(2,:), 'c', 'EdgeColor', 'k')
hold on
axis([-1.5, 1.5, -1.5, 1.5])
axis square
grid on
xlabel('x_1', 'FontSize', 12)
ylabel('x_2', 'FontSize', 12)
title('Rotation by \theta = \pi/4 (45 degrees)', 'FontSize', 14)

colors = ['y', 'r', 'g', 'b', 'm', 'k', 'c', 'y'];
for k = 1:8
    C = A^k * B;
    patch(C(1,:), C(2,:), colors(k), 'EdgeColor', 'k')
end
hold off
saveas(gcf, '../figures/rotation_pi4.png');
fprintf('    ✓ Saved: 8-petaled pattern\n\n');

%% Figure 3: Rotation by theta = pi/12 (15 degrees)
fprintf('[3/8] Generating rotation_pi12.png...\n');

theta = pi/12;
A = [cos(theta), -sin(theta);
     sin(theta),  cos(theta)];

figure('Position', [100, 100, 600, 600]);
clf;
patch(B(1,:), B(2,:), 'c', 'EdgeColor', 'k')
hold on
axis([-1.5, 1.5, -1.5, 1.5])
axis square
grid on
xlabel('x_1', 'FontSize', 12)
ylabel('x_2', 'FontSize', 12)
title('Rotation by \theta = \pi/12 (15 degrees)', 'FontSize', 14)

colors = 'ymrgbck';
for k = 1:24
    C = A^k * B;
    color_idx = mod(k-1, 7) + 1;
    patch(C(1,:), C(2,:), colors(color_idx), 'EdgeColor', 'k')
end
hold off
saveas(gcf, '../figures/rotation_pi12.png');
fprintf('    ✓ Saved: Dense 24-petaled pattern\n\n');

%% Figure 4: Shear Transformation
fprintf('[4/8] Generating shear.png...\n');

A = [1, 2;
     0, 1];

figure('Position', [100, 100, 800, 400]);
clf;
patch(B(1,:), B(2,:), 'c', 'EdgeColor', 'k', 'LineWidth', 1.5)
hold on
axis([-2, 15, -0.5, 1.5])
axis equal
grid on
xlabel('x_1', 'FontSize', 12)
ylabel('x_2', 'FontSize', 12)
title('Shear Transformation', 'FontSize', 14)

colors = ['y', 'r', 'g', 'b', 'm'];
for k = 1:5
    C = A^k * B;
    patch(C(1,:), C(2,:), colors(k), 'EdgeColor', 'k', 'LineWidth', 1.5)
end
hold off
saveas(gcf, '../figures/shear.png');
fprintf('    ✓ Saved: Progressive shearing\n\n');

%% Figure 5: Scaling Transformation
fprintf('[5/8] Generating scale.png...\n');

A = [1/2, 0;
     0,   1/2];

figure('Position', [100, 100, 600, 600]);
clf;
patch(B(1,:), B(2,:), 'c', 'EdgeColor', 'k', 'LineWidth', 1.5)
hold on
axis([0, 1.2, 0, 1.2])
axis square
grid on
xlabel('x_1', 'FontSize', 12)
ylabel('x_2', 'FontSize', 12)
title('Scaling Transformation (factor = 1/2)', 'FontSize', 14)

colors = ['y', 'r', 'g', 'b', 'm'];
for k = 1:5
    C = A^k * B;
    patch(C(1,:), C(2,:), colors(k), 'EdgeColor', 'k', 'LineWidth', 1.5)
end
hold off
saveas(gcf, '../figures/scale.png');
fprintf('    ✓ Saved: Nested shrinking squares\n\n');

%% Figure 6: Swap/Reflection Transformation
fprintf('[6/8] Generating swap.png...\n');

A = [0, 1;
     1, 0];

figure('Position', [100, 100, 600, 600]);
clf;
patch(B(1,:), B(2,:), 'c', 'EdgeColor', 'k', 'LineWidth', 2)
hold on
axis([-0.2, 1.2, -0.2, 1.2])
axis square
grid on
xlabel('x_1', 'FontSize', 12)
ylabel('x_2', 'FontSize', 12)
title('Reflection across x_2 = x_1', 'FontSize', 14)

% Draw reflection line
plot([0, 1.2], [0, 1.2], 'r--', 'LineWidth', 2)

% First reflection
C = A * B;
patch(C(1,:), C(2,:), 'y', 'EdgeColor', 'k', 'LineWidth', 2)

% Second reflection (returns to original)
C2 = A * A * B;
patch(C2(1,:), C2(2,:), 'r', 'EdgeColor', 'k', ...
    'LineWidth', 2, 'FaceAlpha', 0.3)

legend('Original', 'Line x_2=x_1', 'After A*B', 'After A^2*B', ...
    'Location', 'northwest')
hold off
saveas(gcf, '../figures/swap.png');
fprintf('    ✓ Saved: Reflection demonstration\n\n');

%% Figure 7: Rank-1 Nilpotent Transformation
fprintf('[7/8] Generating nilpotent.png...\n');

A = [2,   1;
    -4, -2];

figure('Position', [100, 100, 700, 600]);
clf;
patch(B(1,:), B(2,:), 'c', 'EdgeColor', 'k', 'LineWidth', 2)
hold on
axis([-1, 3, -6, 2])
axis equal
grid on
xlabel('x_1', 'FontSize', 12)
ylabel('x_2', 'FontSize', 12)
title('Rank-1 Nilpotent Transformation', 'FontSize', 14)

% First application: collapse to line
C = A * B;
patch(C(1,:), C(2,:), 'y', 'EdgeColor', 'r', 'LineWidth', 3)

% Draw column space direction
plot([0, 2], [0, -4], 'g--', 'LineWidth', 2)

% Second application: collapse to origin
C2 = A * A * B;
plot(C2(1,:), C2(2,:), 'ro', 'MarkerSize', 15, ...
    'LineWidth', 3, 'MarkerFaceColor', 'r')

legend('Original square', 'After A*B (line)', 'Column space', ...
    'After A^2*B (origin)', 'Location', 'southeast')
hold off
saveas(gcf, '../figures/nilpotent.png');
fprintf('    ✓ Saved: Dimension collapse visualization\n\n');

%% Figure 8: Artistic Composition
fprintf('[8/8] Generating artistic_spiral.png...\n');

% Combine rotation with scaling and shear
theta = pi/16;  % 11.25 degree rotation
R = [cos(theta), -sin(theta);
     sin(theta),  cos(theta)];

S = [1.08, 0.15;   % Slight scaling + shear
     0.05, 1.08];

A = S * R;  % Composition

figure('Position', [100, 100, 700, 700]);
clf;
axis([-20, 20, -20, 20])
axis square
hold on
grid on
xlabel('x_1', 'FontSize', 12)
ylabel('x_2', 'FontSize', 12)
title('Artistic Composition: Expanding Spiral', 'FontSize', 14)

colors = 'cymrgbk';
for k = 0:50
    C = A^k * B;
    color_idx = mod(k, 7) + 1;
    patch(C(1,:), C(2,:), colors(color_idx), 'EdgeColor', 'k')
    
    % Stop if squares get too large
    if max(abs(C(:))) > 25
        break;
    end
end
hold off
saveas(gcf, '../figures/artistic_spiral.png');
fprintf('    ✓ Saved: Expanding spiral pattern\n\n');

%% Summary
fprintf('==========================================================\n');
fprintf('  All 8 figures generated successfully!\n');
fprintf('  Location: ../figures/\n');
fprintf('  Ready to compile LaTeX report.\n');
fprintf('==========================================================\n');
fprintf('\nNext steps:\n');
fprintf('  1. Check figures in ../figures/ directory\n');
fprintf('  2. Run: make (or: pdflatex report.tex)\n');
fprintf('  3. View: ../build/report.pdf\n\n');

