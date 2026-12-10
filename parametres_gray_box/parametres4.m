clear all;
close all;

% параметры моделирования
T_end = 10;
T = 1;
t = 1:T:T_end;
y_0 = 10;

% начальное приближение для системы
a0 = 11.5;
b0 = 14;

% параметры системы
a = 10.23451341;
b = 20.467312341;
A = [0 1; -b -a];
B = [1;1];
A_0 = [0 1; -b0 -a0];

% дискретная система
A_k_0 = T*A_0+eye(2,2);
B_k = T*B;
A_k = T*A+eye(2,2);



% строим стабилизирующий регулятор по этим значениям
% Воспользуемся LQR регулятором
Q = 1e8*eye(2,2);
R = [1];
[K,S,CLP] = dlqr(A_k_0,B_k,Q,R,zeros(2,1));
% проверим как замкнутую регулятором систему
disp(eig(A_k - B*K))
disp(eig(A_k_0 - B*K))
% задание вектора воздействия
u = [];
for i =1:T:T_end
    u = [u,(rand()*2 - 1)*10];
end

x_0 = [0.11;0.1];
x_exp = [x_0];
for i = 2:T:T_end
    x_exp_i = experiment(A_k - B_k*K, B_k,eye(2,1), u(i-1),x_exp(:,i-1));
    x_exp = [x_exp,x_exp_i];
end

theta0 = [a0,b0];
fun = @(theta) diff_J(theta,K,B_k,x_0,u,x_exp,T,T_end);
theta_fmin = fmincon(fun, theta0);
disp(theta_fmin);

