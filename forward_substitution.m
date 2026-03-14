function y = forward_substitution(L, b, N)
    % Algorytm stworzony na podstawie wzoru
    % uogolnionego na podstawianie wprzod
    y = [b(1,1)];
    size = 1;
    
    for i=2:N
        sum = 0;
        for j=1:size
            sum = sum + L(i, j)*y(size, 1);
        end
        size = size+1;
        y = [y ; b(i, 1)-sum];
    end

end

