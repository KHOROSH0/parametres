clear all;
close all;
% параметры моделирования
T = 1;
T_end = 1000;
t = 1:T:T_end;
p_0 = 0.1;
% начальные коэффициенты
a = 100;
b = 100;

% желаемые коэффициенты
a_aim = 0.1;
b_aim = 2;
theta1_ist = a_aim;
theta2_ist = b_aim;
% начальные условия
y_0 = 1;
% некоторый вход
%u = rand(1,T_end)*2 - 1
%u = [1,ones(1,T_end - 1)]
% вектор выхода при моделировании
y = [y_0];
y_aim = [y_0];
u = [];
for i =1:T:T_end
    u = [u,(rand()*2-1)*100];
end
%% здесь формируются результаты эксперимента
% вектор выхода который мы хотим получить (асимптотическая устойчивость)
for i = 2:T:T_end
    phi = [-y_aim(i-1);u(i-1)];
    y_aim_i = experiment([a_aim;b_aim], phi,true);
    y_aim = [y_aim,y_aim_i];
end
%% точное нахождение параметров
theta = precise_parameters(y_aim,T,T_end,u,1,1);
theta1 = theta(1);
theta2 = theta(2);
theta0 = [100;200];
P_t_1 = p_0*eye(2);
y_t_1 = y_0;
theta_t_1 = theta0;
theta_iter1 = [theta0(1)];
theta_iter2 = [theta0(2)];
for i = 2:T:T_end
    [theta_t,P_t,y_t] = recurrent_parametres([a_aim;b_aim],y_t_1,u(i),P_t_1,theta_t_1,1,1,true);
    theta_t_1 = theta_t;
    P_t_1 = P_t;
    y_t_1 = y_t;
    theta_iter1 = [theta_iter1,theta_t(1)];
    theta_iter2 = [theta_iter2,theta_t(2)];
end
theta1_iter = theta_t(1);
theta2_iter = theta_t(2);
% красивенький вывод 
fprintf('\n');
fprintf('╔═══════════╦═══════════╦═══════════════╦═══════════════╦═══════════════╦═══════════════╗\n');
fprintf('║ Параметр  ║ Истинное  ║  МНК (найд.)  ║ Итерац.(найд) ║  Ошибка МНК,%% ║  Ошибка Итер,%%║\n');
fprintf('╠═══════════╬═══════════╬═══════════════╬═══════════════╬═══════════════╬═══════════════╣\n');

% θ₁
fprintf('║ θ₁        ║ %9.4f ║ %13.4f ║ %13.4f ║ %13.4f ║ %13.4f ║\n', ...
        theta1_ist, theta1, theta1_iter, ...
        100*abs(theta1-theta1_ist)/abs(theta1_ist), ...
        100*abs(theta1_iter-theta1_ist)/abs(theta1_ist));

% θ₂
fprintf('║ θ₂        ║ %9.4f ║ %13.4f ║ %13.4f ║ %13.4f ║ %13.4f ║\n', ...
        theta2_ist, theta2, theta2_iter, ...
        100*abs(theta2-theta2_ist)/abs(theta2_ist), ...
        100*abs(theta2_iter-theta2_ist)/abs(theta2_ist));

fprintf('╚═══════════╩═══════════╩═══════════════╩═══════════════╩═══════════════╩═══════════════╝\n');
fprintf('\n');


%% Вывод графиков
figure(1)
plot(t,y_aim)
grid on
figure(2)
plot(t,u)
subplot(2,1,1)
plot(t,theta_iter1)
grid on
subplot(2,1,2)
plot(t,theta_iter2)
grid on
