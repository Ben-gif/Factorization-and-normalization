function [err_norm_v, x, iterations, time] = my_Gauss_Seidel(A, b, N)
    % x - rozwiązanie równania macierzowego
    % iterations - liczba iteracji wykonana w procesie iteracyjnym metody Gaussa-Seidla

    D = get_diagonal(A, N);
    [L, U] = get_LU(A, N);
    A = (-L-U+D);

    x = create_one_matrix(N,1);
    tolerance = 1e-9;
    iterations = 0;
    err_norm_v = [];
    tic;
    while true
        x_prev = x;
        for i=1:N
            sum1 = 0;
            sum2 = 0;
            for j=1:i-1
                sum1 = sum1 + A(i,j)*x(j, 1);
            end
    
            for j=i+1:N
                sum2 = sum2 + A(i,j)*x_prev(j,1);
            end

            x(i,1) = (b(i,1) - sum1- sum2)/A(i,i);
        end
        
        err_norm = my_Euclidean_norm(mul_matrix(A, x, N, N, 1)-b ,N);
        err_norm_v = [err_norm_v, err_norm];

        if err_norm < tolerance || iterations >= 1000
            break;
        end
        iterations = iterations + 1;
    end
    time = toc;
end

