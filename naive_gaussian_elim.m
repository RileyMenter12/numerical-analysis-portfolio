function NaiveGaussianElimination(A, B, n) % Naive Gaussian Elimination
    % Forward Elimination
    for k = 1:n-1
        for i = k+1:n
            xmulti = A(i, k) / A(k, k);
            for j = k+1:n
                A(i, j) = A(i, j) - (xmulti * A(k, j));
            end
            
            B(i) = B(i) - (xmulti * B(k));
        end
    end

    % Backward Substitution
    X(n) = B(n) / A(n, n);

    for i = n-1:-1:1
        sum = B(i);

        for j = i+1:n
            sum = sum - (A(i,j) * X(j));
        end

        X(i) = sum / A(i, i);
    end

    disp(X); % Outputs the solutions for x1, x2, x3, x4
end

A = [2 4 -2 -2; -3 -3 8 -2; 1 2 4 -3; -1 1 6 -3];  % n x n Matrix (4x4 in this case)
B = [-4; 7; 5; 7]; % n x 1 linear combination (4x1 in this case)
n = 4; % n x n (4 in this case)
NaiveGaussianElimination(A, B, n);