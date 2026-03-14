clear all

% Zadanie B

% Wyliczanie rozmiaru macierzy
c = 8;
d = 7;
N = 900 + c*10 + d;

% Przygotowanie danych do
% wypelnienia macierzy A
e = 6;
a1 = 5 + 4;
a2 = -1;
a3 = -1;

% Tworzy macierz A o rozmiarze
% NxN wypełnioną zerami
A = create_zero_matrix(N, N);

% Wypełnia macierz adekwatnie z danymi
% (5 diagonali)
A = fill_A_matrix(A, a1, a2, a3, N, N);

% Tworzy wektor kolumnowy b
% wypelnia danymi na podstawie
% 3 cyfry numeru indeksu
a = 1;
b = create_b_vector(N, a);

% Uzycie metody Jacobiego
[err_norm_Jacobi, x_Jacobi, iterations_Jacobi, time_J] = my_Jacobi(A, b, N);

% Uzycie metody Gaussa-Seidela
[err_norm_Gauss_Seidel, x_Gauss_Seidel, iterations_Gauss_Seidel, time_GS] = my_Gauss_Seidel(A, b, N);

disp("Czas Jacobiego: ")
disp(time_J)
disp("Czas Gaussa-Seidela: ")
disp(time_GS)
plot_task_B(err_norm_Jacobi, err_norm_Gauss_Seidel);

% Zadanie C
a1 = 3;
a2 = -1;
a3 = -1;

A = create_zero_matrix(N, N);
A = fill_A_matrix(A, a1, a2, a3, N, N);

[err_norm_Jacobi, x_Jacobi, iterations_Jacobi, time_J] = my_Jacobi(A, b, N);
[err_norm_Gauss_Seidel, x_Gauss_Seidel, iterations_Gauss_Seidel, time_GS] = my_Gauss_Seidel(A, b, N);

disp("Czas Jacobiego: ")
disp(time_J)
disp("Czas Gaussa-Seidela: ")
disp(time_GS)
plot_task_B(err_norm_Jacobi, err_norm_Gauss_Seidel);

% Uzycie metody bezposredniej
x = my_direct_method(A, b, N);
