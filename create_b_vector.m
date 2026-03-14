function b = create_b_vector(rows, index_number)
    b = [];
    % Wypelnij wektor kolumnowy b
    % danymi z fukncji sinus
    for row=1:rows
        b = [b ; sin(row *(index_number + 1))];
    end
end

