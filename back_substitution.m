function x = back_substitution(U,y,N)
    % Algorytm stworzony na podstawie wzoru
    % uogolnionego na podstawianie wstecz
    x = (y(N,1)/U(N,N));
    size = 1;
    
    for i=2:N 
        sum = 0;
        for j=N:-1:N-size+1
            sum = sum + U(i, j)*x(size-(N-j), 1);
        end
        size = size+1;
        x = [(y(i,1) - sum)/U(i,i) ; x];
    end
end

