function sum = sum_matrix(matrix1, matrix2, N)
    sum = matrix1;
    for i=1:N
        for j=1:N
            sum(i,j) = sum(i,j) + matrix2(i,j);
        end
    end
end

