function [err_norm_v, x,iterations, time] = my_Jacobi(A, b, N)
    % x - rozwiązanie równania macierzowego
    % iterations - liczba iteracji wykonana w procesie iteracyjnym metody Jacobiego

    D = get_diagonal(A, N);
    [L, U] = get_LU(A, N);
    M = get_M_Jacobi(D, L, U, N);
    bm = mul_matrix(inverse_diagonal(D,N), b, N, N, 1);

    x = create_one_matrix(N, 1);
    tolerance = 1e-9;
    iterations = 0;
    err_norm_v = [];
    tic;
    while true
        x_prev = x;
        x = mul_matrix(M, x_prev, N, N, 1) + bm;
        err_norm = my_Euclidean_norm(mul_matrix(A, x, N, N, 1)-b,N);
        err_norm_v = [err_norm_v, err_norm];

        if err_norm < tolerance || iterations >= 1000
            break
        end
        iterations = iterations + 1;
    end
    time = toc;
end

