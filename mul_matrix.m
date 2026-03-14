function multiplication = mul_matrix(matrix1, matrix2, M1, N1M2, N2)
    multiplication = create_zero_matrix(M1, N2);
    
    for z=1:M1
        for i=1:N2
            sum = 0;
            for j=1:N1M2
                sum = sum + matrix1(z,j)*matrix2(j,i);
            end
            multiplication(z, i) = sum;
        end
    end
end

