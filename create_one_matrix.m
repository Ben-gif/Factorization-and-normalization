function matrix = create_one_matrix(rows,columns)
    row = [];
    for i=1:columns
        row = [row 1];
    end

    matrix = row;

    for j=2:rows
        matrix = [matrix ; row];
    end
    
end