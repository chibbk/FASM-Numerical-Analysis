f = @(x) x.^2 - 2;
tol = 1e-4;
approximations = bisection(f, 1, 2, tol);
root_approx = approximations(end)
x = linspace(1, 2, 400);
plot(x, f(x), 'LineWidth', 1.5); hold on;
yline(0, '--');
plot(root_approx, 0, 'ro', 'MarkerSize', 8, 'MarkerFaceColor', 'r');
title('f(x) = x^2 - 2 and bisection approximation');
xlabel('x'); ylabel('f(x)');
grid on;

