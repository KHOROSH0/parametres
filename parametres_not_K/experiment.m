function y_return = experiment(parametres, phi_t_1, flag_d)
    if flag_d == true
        d = (rand(1)*2 - 1)*0.01
    else
        d = 0;
    end
    y_return = phi_t_1'*parametres  + d; 
end

