% Evaluating poynomials (Hw #1)

function P = horner(n, coeffs, x)
    P = coeffs(1);

    for i = 2:n  % from 2nd coeff onwards to length of array
        P = P * x + coeffs(i); 
    end
end

coeffs = [2, 0, 3, -10, 12];  % Coeff for 2x^4 + 0x^3 + 3x^2 - 10x + 12
x = -2; % @ x = -2
value = horner(length(coeffs), coeffs, x);
disp(value);  % Should be 76

coeffs1 = [3, 0, -14, 5, 0, -4];  % Coeff for 3x^5 + 0x^4 - 14x^3 + 5x^2 + 0x - 4
x1 = 2; 
value = horner(length(coeffs1), coeffs1, x1);
disp(value);  % Should be 0
% Taylor Series coefficients by Complete Horner's Algorithm (Hw #2)

function cj = completeHorner(r, an)
    n = length(an);
    cj = an;

    for k = 1:n % 1-based indexing (slight difference from pseudocode in class)
        for j = (n-1):-1:k
            cj(j) = cj(j) + (r * cj(j + 1));
        end
    end

    disp(cj)
end

an = [3, 7, -19, 0, 2];  % Coeff for 3 + 7x - 19x^2 + 0x^3 + 2x^4
r = 2; % about x = 2
completeHorner(r, an); % Should output -27 -5 29 16 2