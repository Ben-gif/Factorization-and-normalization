function D = get_diagonal(matrix, N)
    D = matrix;

    for i=1:N
        for j=1:N
            if j ~= i 
                D(i,j) = 0;
            end
        end
    end
    
end

