function D_inv = inverse_diagonal(D,N)
    D_inv = D;
    for i=1:N
        D_inv(i, i) = 1/D(i,i);
    end
end

