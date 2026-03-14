function M = get_M_Jacobi(D, L, U, N)
    % D jest macierzą diagonalną, wiec można ją normalnie
    % odwrocić poprzez odwrocenie wartości niezerowych (na diagonali)

    D_inv = inverse_diagonal(D,N);
    sum_LU = sum_matrix(L, U, N);
    M = -(mul_matrix(D_inv, sum_LU, N, N, N));
end

