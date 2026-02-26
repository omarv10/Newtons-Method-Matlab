addpath("./src/");
clear;

% --- Setup ---
f = @(x) cos(x);      % Function of choice
df = @(x) -sin(x);    % Derivative
x0 = 1.0;             % Initial guess
precision = 0.001;    % Precision
max_steps = 50;       % Iteration limit

% --- Apply Method ---
[root, iterations] = Function_newton_method(f, df, x0, precision, max_steps);

% --- Display Results ---
fprintf('Estimated Root: %.6f\n', root);
fprintf('Iterations: %d\n', iterations);

% --- Visualizations ---
x_vals = linspace(0, pi, 100);
y_vals = f(x_vals);

figure;
plot(x_vals, y_vals, 'b-', 'LineWidth', 2); hold on;
yline(0, 'k--'); % x-axis
plot(root, 0, 'ro', 'MarkerSize', 10, 'MarkerFaceColor', 'r'); % The root
grid on;
title('Newton Method Verification: f(x) = cos(x)');
xlabel('x');
ylabel('f(x)');
legend('cos(x)', 'x-axis', 'Estimated Root');