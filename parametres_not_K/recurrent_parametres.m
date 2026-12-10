function [theta_t,P_t,y_t] = recurrent_parametres(parametres,y_0,u,P_t_1,theta_t_1,n,m,d_flag)
    %% Итеративное обновление параметров системы
    % Измеряем y и u на текущем шаге
    phi_t = phi_for_y_u1(y_0,u,2,n,m);
    y_t = experiment(parametres,phi_t,d_flag);
    % 2) Вычисляем матрицу L 
    L_t = P_t_1*phi_t/(1 + phi_t'*P_t_1*phi_t);
    % 3) Обновляем параметры
    theta_t = theta_t_1 + L_t*(y_t - phi_t'*theta_t_1);
    % 4) Обновляем матрицу P
    P_t = P_t_1 - P_t_1*phi_t*phi_t'*P_t_1/(1 + phi_t'*P_t_1*phi_t);
end








