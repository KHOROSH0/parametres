function J = diff_J(theta,K,B,x_0,u,x,T,T_end)
    a = theta(1);
    b = theta(2);
    [A,B] = A_B__theta(a,b,K,B);
    x_exp = [x_0];
    J = 0;
    J = J + norm((x_0 - x(:,1)),2);
    for i = 2:T:T_end
        x_exp_i = experiment(A-B*K, B,eye(2,1), u(i-1),x_exp(:,i-1));
        %disp(eig(A - B*K));
        x_exp = [x_exp,x_exp_i];
        diff_x = x_exp_i - x(:,i);
        J = J + norm(diff_x,2);
    end
end