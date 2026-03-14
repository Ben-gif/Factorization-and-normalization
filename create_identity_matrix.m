function I = create_identity_matrix(N)
    % Tworzenie macierzy jednostkowej
    I = create_zero_matrix(N, N);
    column = 1;
    for row=1:N
        I(row, column) = 1;
        column = column + 1;
    end
end

