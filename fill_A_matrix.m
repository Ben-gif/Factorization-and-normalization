function A = fill_A_matrix(A, a1, a2, a3, rows, columns)
    % Przypadki rozne dla pierwszych 
    % i ostatnich dwoch kolumn
    column = 1;
    for row=1:rows
        if column == 1
           A(row, column) = a1;
           A(row, column+1) = a2;
           A(row, column+2) = a3;
        elseif column == 2
           A(row, column-1) = a2;
           A(row, column) = a1;
           A(row, column+1) = a2;
           A(row, column+2) = a3;
        elseif column == columns-1
           A(row, column-2) = a3;
           A(row, column-1) = a2;
           A(row, column) = a1;
           A(row, column+1) = a2;
        elseif column == columns
           A(row, column-2) = a3;
           A(row, column-1) = a2;
           A(row, column) = a1;
        else
           A(row, column-2) = a3;
           A(row, column-1) = a2;
           A(row, column) = a1;
           A(row, column+1) = a2;
           A(row, column+2) = a3;
        end
        column = column + 1;
    end
end

