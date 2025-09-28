% Taylor Series coefficients by Complete Horner's Algorithm (Project #1)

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

an = [10, 0, -4, -3, 0, 1];  % Coeff for 10 + 0x - 4x^2 - 3x^3 + 0x^4 + x^5
r = 2; % about x = 2
completeHorner(r, an); % Should output 2, 28, 58, 37, 10, and 1 
% Convert number in decimal to octal using division & multiplication algorithms

function DecimalToOctal = Convert(num)
    base = 8;
    intNum = fix(num); % Integer part (truncates number by rounding to nearest integer toward zero)
    intDec = num - intNum; % Decimal part

    intNum_oct = 0;
    i = 1;
    tmp = intNum;

    % Converts the integer part
    while (tmp ~= 0)
        intNum_oct = intNum_oct + mod(tmp, base) * i;
        tmp = fix(tmp/base);
        i = 10*i;
    end

    integer = string(intNum_oct); % Convert to string (Question Instructions)
    % disp(intNum_oct)

    decimal = ""; % Empty string to store decimal part of octal number
    remove = 0; % Initialize, keep track of integers that occur below

    % Converts the decimal part
    while (rem(intDec, 1) ~= 0) % Checks if remainder is zero
        currNum = (intDec - remove) * 8; % Multiply decimal
        intDec = currNum; % Update
        remove = fix(intDec); % Grabs integer part
        decimal = append(decimal, string(remove)); % Store value for decimal part of octal number
    end

    disp(append(integer, '.', decimal)) % Combine the strings and output
end

% num = 3690.59375; % FOR TESTING, output 7152.46
num = 16434824.02040809392929077148; % Should get 76543210.01234567
Convert(num)