function plot_task_C(err_norm_J, err_norm_GS)
    
    figure(2);
    semilogx(err_norm_J);
    hold on
    semilogx(err_norm_GS);
    hold off
    grid on

    xlabel("Ilosc Iteracji");
    ylabel("Norma residuum");
    title("Wykres błędu")
    legend('Jacobi', 'Gauss-Seidel');

end

