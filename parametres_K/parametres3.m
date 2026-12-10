clear all;
close all;

% параметры моделирования
T_end = 1000;
T = 1;
t = 1:T:T_end;
y_0 = 10;

% начальное приближение для системы
a0 = 11.5123;
b0 = 14.5;

% параметры системы
a = 11.5;
b = 14.672;
A = [0 1; -b -a];
B = [0;1];
A_0 = [0 1; -b0 -a0];

% дискретная система
A_k_0 = T*A_0+eye(2,2);
B_k = T*B;
A_k = T*A+eye(2,2);



% строим стабилизирующий регулятор по этим значениям
% Воспользуемся LQR регулятором
Q = eye(2,2);
R = [1];
[K,S,CLP] = dlqr(A_k_0,B_k,Q,R,zeros(2,1));
% проверим как замкнутую регулятором систему
disp(eig(A_k_0 - B_k*K));
disp(eig(A_k - B_k*K));
% задание вектора воздействия
u = [];
for i =1:T:T_end
    u = [u,rand()*100 - 50];
end

% эксперимент
x_0 = [10;1];
x_exp = [x_0];
for i = 2:T:T_end
    x_exp_i = experiment(A_k - B_k*K, B_k,eye(2,1), u(i-1),x_exp(:,i-1));
    x_exp = [x_exp,x_exp_i];
end
%% нахождение параметров используя точный метод и рекуррентный метод
theta = precise_parameters(x_exp(2,:),T,T_end,[x_exp(1,:); u],1,1,1);
disp('parametres')
disp(theta)
a_precise = 1 - B_k(2)*K(2) + theta(1)
b_precise = -B_k(2)*K(1) - theta(2)





