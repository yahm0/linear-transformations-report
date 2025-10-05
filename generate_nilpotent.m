% Generate nilpotent transformation figure
B = [0, 0, 1, 1;
     0, 1, 1, 0];

A = [2, 1;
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
plot(C2(1,:), C2(2,:), 'ro', 'MarkerSize', 15, 'LineWidth', 3, 'MarkerFaceColor', 'r')

legend('Original square', 'After A*B (line)', 'Column space', 'After A^2*B (origin)', 'Location', 'southeast')
hold off
saveas(gcf, 'figures/nilpotent.png');
close all;
disp('Nilpotent figure generated successfully!');
