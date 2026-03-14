function [L, U] = factorization(A,N)
    U = A;
    L = create_identity_matrix(N);

    for i=2:N
        for j=1:i-1
            L(i,j) = U(i,j)/ U(j,j);
            U(i,:) = U(i,:) - L(i,j) * U(j,:);
        end
    end
end

