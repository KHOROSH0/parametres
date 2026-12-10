function phi_return = phi_for_y_u1(y,u,current_time,n,m)
    phi_y = [];
    phi_u = [];
    for i = 1:n
        phi_y = [phi_y;-y(current_time - i)];
    end
    for i = 1:m
        for j = 1:2
            phi_u = [phi_u;u(j,current_time - i)];
    end
    phi_return = [phi_y;phi_u];
end