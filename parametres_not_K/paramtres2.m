clear all;
close all;
p_0 = 0.01;
%% истинные значения
alpha = 0.1;
beta = 1.3;
theta1_ist = beta - 1;
theta2_ist = alpha;
theta3_ist = beta;
T_end = 500;
T_end_reccurent = 500;
T = 1;
t = 1:T:T_end;
y_0 = 10;
%% задание векторов воздействия r,v
v = [];
r = [];
for i =1:T:T_end
    v = [v,randi([-5000,5000])];
    r = [r,randi([-5000,5000])];
end

%% здесь     формируются результаты эксперимента
% вектор выхода который мы хотим получить (асимптотическая устойчивость)
y_aim = [y_0];
for i = 2:T:T_end
    y_aim_i = experiment([-1 + beta; alpha;beta],[-y_aim(i-1);v(i-1)*v(i-1);r(i-1)],false);
    y_aim = [y_aim,y_aim_i];
end

%% Ищем параметры точно
theta = precise_parameters(y_aim - r,T,T_end,[v.*v],1,1);
theta1 = theta(1);
theta2 = theta(2);
theta3 = theta(1) + 1;
%% Ищем параметры итеративно
theta0 = [1;1];
P_t_1 = p_0*eye(2);
y_t_1 = y_0 - r(1);
theta_t_1 = theta0;
theta_iter1 = [theta0(2) - 1];
theta_iter2 = [theta0(1)];
theta_iter3 = [theta0(2)];
for i = 2:T:T_end
    [theta_t,P_t,y_t] = recurrent_parametres([alpha;beta],y_t_1 - r(i),v(i)*v(i),P_t_1,theta_t_1,1,1,true);
    theta_t_1 = theta_t;
    P_t_1 = P_t;
    y_t_1 = y_t;
    theta_iter1 = [theta_iter1,theta_t(2) - 1];
    theta_iter2 = [theta_iter2,theta_t(1)];
    theta_iter3 = [theta_iter3,theta_t(2)];
end
theta1_iter = theta_t(2) - 1;
theta2_iter = theta_t(1);
theta3_iter = theta_t(2);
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

% θ₃
fprintf('║ θ₃        ║ %9.4f ║ %13.4f ║ %13.4f ║ %13.4f ║ %13.4f ║\n', ...
        theta3_ist, theta3, theta3_iter, ...
        100*abs(theta3-theta3_ist)/abs(theta3_ist), ...
        100*abs(theta3_iter-theta3_ist)/abs(theta3_ist));

fprintf('╚═══════════╩═══════════╩═══════════════╩═══════════════╩═══════════════╩═══════════════╝\n');
fprintf('\n');


%% Вывлж графиков
figure(1)
plot(t,y_aim)
grid on
subplot(2,1,1)
plot(t,theta_iter1)
grid on
subplot(2,1,2)
plot(t,theta2_iter)
subplot(2,1,1)
plot(t,theta_iter2)
grid on
subplot(2,1,2)
plot(t,theta_iter3)
grid on




