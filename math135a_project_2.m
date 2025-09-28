function SPP(A, B, n) % Naive Gaussian Elimination (With Scaled Partial Pivoting)
    S = zeros(1,n); % Initialize Scale Vector (1xn)
    I = 1:n; % Initialize Index Vector (1, 2, ... n)
    X = zeros(1,n); % Initialize Solution vector (1xn)

    % Forward Elimination
    for i = 1:n
        smax = 0;

        for j = 1:n
            smax = max(smax, abs(A(i, j)));
        end
        
        S(i) = smax;
    end

    for k = 1:n-1
        rmax = 0;
        l = k;

        for i = k:n
            r = abs(A(I(i),k)) / S(I(i));

            if r > rmax
                rmax = r;
                l = i;
            end
        end

        temp = I(l); % For swapping indexes
        I(l) = I(k);
        I(k) = temp;

        for i = k + 1:n
            xmult = A(I(i),k) / A(I(k),k);

            for j = k + 1:n
                A(I(i),j) = A(I(i),j) - xmult * A(I(k),j);
            end

            A(I(i), k) = xmult;
        end
    end

    % Backward Substitution
    for k = 1:n-1
        for i = k + 1:n
            B(I(i)) = B(I(i)) - A(I(i), k) * B(I(k));
        end
    end

    X(n) = B(I(n)) / A(I(n),n);

    for i = n - 1:-1:1
        sum = B(I(i));

        for j = i + 1:n
            sum = sum - A(I(i),j) * X(j);
        end

        X(i) = sum / A(I(i),i);
    end

    disp(X); % Outputs the solution vector x1, x2, x3, x4
end

A = [0.4096 0.1234 0.3678 0.2943; 0.2246 0.3872 0.4015 0.1129; 0.3645 0.1920 0.3781 0.0643; 0.1784 0.4002 0.2786 0.3927];  % n x n Matrix (4x4 in this case)
B = [0.4043; 0.1550; 0.4240; 0.2557]; % n x 1 linear combination (4x1 in this case)
n = 4; % n x n (4 in this case)
SPP(A, B, n);
% TESTING: Example given in lecture (To show that it works)
A2 = [3 -13 9 3; -6 4 1 -18; 6 -2 2 4; 12 -8 6 10];  % n x n Matrix (4x4 in this case)
B2 = [-19; -34; 16; 26]; % n x 1 linear combination (4x1 in this case)
SPP(A2, B2, n); % Should be 3, 1, -2, 1
function triSolve(A, b) % Directly from discussion
    a = diag(A, -1);
    d = diag(A, 0);
    c = diag(A, 1);
    N = size(A, 1);
    X = zeros(1, N);

    for i = 2:N
        multi = a(i - 1) / d(i - 1);
        d(i) = d(i) - multi * c(i - 1);
        b(i) = b(i) - multi * b(i - 1);
    end

    % "Adjusting each Element"
    X(N) = b(N) / d(N);
    for i = N - 1:-1:1
        X(i) = (b(i) - c(i) * X(i + 1)) / d(i);
    end

    disp(X);
end

n = 5; % Size of matrix
c = -ones(1, n - 1); % Subdigonal
d = 4 * ones(1, n); % Main diagonal
a = -ones(1, n - 1); % Superdiagonal

A = diag(a, -1) + diag(d, 0) + diag(c, 1);
b = [-20, 40 * ones(1, n - 2), 40];

triSolve(A, b);