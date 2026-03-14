function x = my_direct_method(A, b, N)
    % Uzycie faktoryzacji do 
    % rozwiazania rowanania
    [L, U] = factorization(A, N);

    % Uzycie podstawiania wprzod
    y = forward_substitution(L, b, N);

    % oraz podstawiania wstecz
    x = back_substitution(U, y, N);
end

