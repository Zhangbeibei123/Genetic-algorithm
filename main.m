clear
clc
% 定义原始适应度函数
fitnessFunc = @(x) x.*cos(4*pi*x) + x.*sin(20*pi*x) + 2;
% 定义遗传算法参数
options = gaoptimset('PopulationSize', 50, 'Generations', 100, 'EliteCount', 2, 'TolFun', 1e-6);

% 寻找最小值点
[x_min, fval_min] = ga(fitnessFunc, 1, [], [], [], [], 0, 1, [], options);

% 寻找最大值点
fitnessFunc_max = @(x) -fitnessFunc(x); % 取适应度函数的负值
[x_max, fval_max] = ga(fitnessFunc_max, 1, [], [], [], [], 0, 1, [], options);

disp(['最小值点 x = ', num2str(x_min)]);
disp(['最小值 f(x) = ', num2str(fval_min)]);
disp(['最大值点 x = ', num2str(x_max)]);
disp(['最大值 f(x) = ', num2str(-fval_max)]);

% 可视化结果
x_range = linspace(0, 1, 1000);
f_values = x_range.*cos(4*pi*x_range) + x_range.*sin(20*pi*x_range) + 2;
figure;
plot(x_range, f_values, 'b-');
hold on;
plot(x_min, fval_min, 'go', 'MarkerSize', 10, 'MarkerFaceColor', 'g');
plot(x_max, -fval_max, 'ro', 'MarkerSize', 10, 'MarkerFaceColor', 'r');
xlabel('x');
ylabel('f(x)');
title('函数 f(x) 的最值点');
legend('f(x) = xlog2(x) + x^2*sin(25x) + 1', ['最小值点 (x = ', num2str(x_min, '%.6f'), ', f(x) = ', num2str(fval_min, '%.6f'), ')'], ['最大值点 (x = ', num2str(x_max, '%.6f'), ', f(x) = ', num2str(-fval_max, '%.6f'), ')']);
grid on;
