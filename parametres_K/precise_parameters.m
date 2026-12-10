function theta = precise_parameters(y_experiment, T,T_end,u_signal,n,m,l)
    %% для точного нахождения векторая параметров
    % минимизация функции потерь по вектору параметров
    % формируем матрицу R
    R = 0;
    for i = 2:T:T_end
        phi = phi_for_y_u1(y_experiment,u_signal,i,n,m);
        R_step = phi*phi';
        R = R + R_step; 
    end
    % формируем вектор W
    w = 0;
    for i = 2:T:T_end
        phi = phi_for_y_u1(y_experiment,u_signal,i,n,m);
        w_i = phi*y_experiment(i);
        w = w + w_i;
    end
    theta = inv(R)*w;
end