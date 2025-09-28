function Bisection(f, a, b, nmax, e)
    fa = f(a);
    fb = f(b);

    if sign(fa) == sign(fb)
        disp("Error! f(x) has the same sign at a & b");
        return
    end

    error = b - a;

    % for table format
    fprintf('%-5s %-15s %-20s %-15s\n', 'n', 'c', 'f(c)', 'Abs Error');
    fprintf('%s\n', repmat('-', 1, 60));

    for n = 0:nmax
        error = error / 2;
        c = a + error;
        fc = f(c);

        % Output CURRENT iteration
        fprintf('%-5d %-15.10f %-20.15f %-15.10f\n', n, c, fc, abs(error));

        if abs(error) < e
            disp("Convergence");
            return;
        end
        
        if sign(fc) ~= sign(fa)
            b = c;
            fb = fc;
        else 
            a = c;
            fa = fc;
        end
    end
end

f = @(x) exp(sin(x)) + x^4 - 2*x^3 - x^2 - 1; % f(x) = e^(sin(x)) + x^4 - 2x^3 - x^2 - 1
a = -2;
b = -1/2;
nmax = 5; % Output first 5 as stated in problem
e = 10^-6; % Error 10^-6

Bisection(f, a, b, nmax, e);

a2 = -1/2;
b2 = -2;

Bisection(f, a2, b2, nmax, e);

% ------------------------------------------------------------------------------------------------------

function Newton(f, fp, x, nmax, e, delta)
    fx = f(x);

    % for table format
    fprintf('%-5s %-15s %-20s %-15s\n', 'n', 'x', 'f(x)', 'd');
    fprintf('%s\n', repmat('-', 1, 60));

    for n = 1:nmax
        fp_value = fp(x);

        if abs(fp_value) < delta
            disp("Small derivative");
            fprintf("Iterations: %d\n", n);
            fprintf("Root approximation: %f\n", x);
            return;
        end
        
        d = fx / fp_value;
        x = x - d;
        fx = f(x);

        % Output CURRENT iteration
        fprintf('%-5d %-15.10f %-20.15f %-15.10f\n', n, x, fx, abs(d));

        if abs(d) < e
            return;
        end
    end
end

%{
f = @(x) exp(sin(x)) + x^4 - 2*x^3 - x^2 - 1; % f(x) = e^(sin(x)) + x^4 - 2x^3 - x^2 - 1
fp = @(x) exp(sin(x))*cos(x) + 4*x^3 - 6*x^2 - 2*x; % e^(sin(x)*cos(x) + 4x^3 - 6x^2 - 2x
x = -0.43;
nmax1 = 30;
e = 10^-6; % Error 10^-6
delta = 10^-15; % Not given, set to 10^-15

Newton(f, fp, x, nmax1, e, delta);

x_1 = 3; % Now with a different initial point
Newton(f, fp, x_1, nmax1, e, delta);
%}

% ------------------------------------------------------------------------------------------------------

function Secant(f, x0, x1, nmax, e)
    fx0 = f(x0);
    fx1 = f(x1);

    % for table format
    fprintf('%-5s %-15s %-20s %-15s\n', 'n', 'xn', 'f(n)', '');
    fprintf('%s\n', repmat('-', 1, 60));

    if abs(fx1) > abs(fx0)
        % Swap variables
        temp = x1;
        x1 = x0;
        x0 = temp;
    end

    for n = 2:nmax
        if abs(fx1) > abs(fx0)
            temp = x1;
            x1 = x0;
            x0 = temp;

            temp = fx1;
            fx1 = fx0;
            fx0 = temp;
        end
        
        d = (x1 - x0) / (fx1 - fx0) * fx1;
        x0 = x1;
        fx0 = fx1;
        x1 = x1 - d;
        fx1 = f(x1);

        % Output CURRENT iteration
        fprintf('%-5d %-15.10f %-20.15f %-15.10f\n', n, x0, fx0, abs(d));
        
        if abs(d) < e
            disp("Convergence")
            return;
        end
    end
end

%{
% To get x1
f = @(x) x - 0.5*sin(x) - 1; % x - 0.5sin(x) - 1
fp = @(x) 1 - 0.5*cos(x);
x0 = 0.5;
nmax1 = 1;
e = 10^-6; % Error 10^-6
delta = 10^-15; % Not given, set to 10^-15
Newton(f, fp, x, nmax1, e, delta) % for getting x1

x1 = 1.8092781866; % From output
nmax = 30;
Secant(f, x0, x1, nmax, e)
%}

% ------------------------------------------------------------------------------------------------------

function FixedPoint(f, g, x0, e, nmax)
    % Print table header
    fprintf('%-5s %-15s %-20s %-15s\n', 'n', 'xn', 'f(n)', 'Abs Error');
    fprintf('%s\n', repmat('-', 1, 60));

    % Iterations
    for n = 1:nmax
        x1 = g(x0); % Compute next value
        error = abs(x1 - x0);

        if error < e
            return
        end

        fprintf('%-5d %-15.10f %-20.15f %-15.10f\n', n, x1, f(x1), error);
        x0 = x1; % Update x0
%{
        if error < e
            return
        end
%}
    end
end

f = @(x) x - 0.5 * sin(x) - 1;
g = @(x) 0.5 * sin(x) + 1;
x0 = 0.5;
e = 10^-6; % Chose this
nmax= 100;

FixedPoint(f, g, x0, e, nmax);