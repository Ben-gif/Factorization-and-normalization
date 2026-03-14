function vector_t = transpose_vector(vector, M, N)
    vector_t = create_zero_matrix(N ,M);
    if N == 1
        for i=1:M
            vector_t(1, i) = vector(i, 1);
        end
    elseif M == 1
        for i=1:N
            vector_t(i, 1) = vector(1, i);
        end
    end
end

