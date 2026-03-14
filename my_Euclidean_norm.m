function norm = my_Euclidean_norm(vector,N)
    sum = 0;
    for i=1:N
        sum = sum + vector(i,1)^2;
    end
    norm = sqrt(sum);
end

