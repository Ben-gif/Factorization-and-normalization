function [L,U] = get_LU(A,N)
    L = create_zero_matrix(N, N);
    U = create_zero_matrix(N, N);

    for i=1:N
        for j=1:N
            if j < i
                L(i,j) = A(i,j);
            elseif j > i
                U(i,j) = A(i,j);
            end
        end
    end
end

