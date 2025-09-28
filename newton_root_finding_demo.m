function Newton(f, fp, x, nmax, e, delta)
    fx = f(x);
    fprintf('%-5s %-15s %-20s %-15s\n', 'n', 'x', 'f(x)', '(d)');
    fprintf('%s\n', repmat('-', 1, 60));

    for n = 1:nmax
        fp_value = fp(x);

        if abs(fp_value) < delta
            disp("Small derivative: Newton's method fails.");
            fprintf("Iterations: %d\n", n);
            fprintf("Root approximation: %f\n", x);
            return;
        end

        d = fx / fp_value;
        x_new = x - d;
        fx_new = f(x_new);

        % Print current iteration
        fprintf('%-5d %-15.10f %-20.15f %-15.10f\n', n, x_new, fx_new, abs(d));

        % Check for convergence
        if abs(d) < e
            disp("Convergence achieved.");
            fprintf("Iterations: %d\n", n);
            fprintf("Root approximation: %f\n", x_new);
            return;
        end

        % Update for next iteration
        x = x_new;
        fx = fx_new;
    end
end

% Define the function and its derivative
f = @(x) exp(sin(x)) + x^4 - 2*x^3 - x^2 - 1;
fp = @(x) exp(sin(x)) * cos(x) + 4*x^3 - 6*x^2 - 2*x;

% Parameters
nmax = 100; % Set high to allow sufficient iterations
e = 1e-6; % Tolerance for absolute error
delta = 1e-15; % Small derivative threshold

% Apply Newton's method for both initial points
fprintf('\nUsing initial point x0 = -0.43:\n');
Newton(f, fp, -0.43, nmax, e, delta);

fprintf('\nUsing initial point x0 = 3:\n');
Newton(f, fp, 3, nmax, e, delta);